<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, servlet.InventoryItem, java.text.SimpleDateFormat, java.time.LocalDate, java.time.temporal.ChronoUnit" %>
<!DOCTYPE html>
<html>
<head>
    <title>Inventory List</title>
    <style>
        /* Animated gradient background */
        body {
            font-family: Arial;
            margin: 40px;
            text-align: center;
            background: linear-gradient(-45deg, #fbc2eb, #a6c1ee, #f5f7fa, #c2e9fb);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
        }
        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        h2 { margin-bottom: 20px; }

        table {
            border-collapse: collapse;
            width: 90%;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.9); /* semi-transparent table background */
            border-radius: 10px;
            overflow: hidden;
            animation: floatTable 4s ease-in-out infinite;
        }
        @keyframes floatTable {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-5px); }
        }

        th, td { border: 1px solid #ccc; padding: 8px; text-align: center; }
        th { background-color: #007bff; color: #fff; }
        .expiring { background-color: #ffcccc; } /* highlight items expiring soon */

        a { text-decoration: none; padding: 5px 10px; border-radius: 3px; }
        .btn-add { background-color: #28a745; color: #fff; }
        .btn-edit { background-color: #ffc107; color: #000; }
        .btn-delete { background-color: #dc3545; color: #fff; }
        a:hover { opacity: 0.8; }
    </style>
    <script>
        function showExpiryAlert(message) {
            if (message) alert(message);
        }
    </script>
</head>
<body>

<h2>Inventory Items</h2>
<a href="addInventory.jsp" class="btn-add">➕ Add New Item</a>
<br><br>

<%
    List<InventoryItem> items = (List<InventoryItem>) request.getAttribute("inventoryList");
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

    StringBuilder expiryMsg = new StringBuilder();
    LocalDate today = LocalDate.now();

    if (items != null) {
        for (InventoryItem item : items) {
            if (item.getExpiryDate() != null) {
                LocalDate expiry = item.getExpiryDate().toLocalDate();
                long daysLeft = ChronoUnit.DAYS.between(today, expiry);
                if (daysLeft == 2) {
                    expiryMsg.append("⚠ Item '").append(item.getName()).append("' expires in 2 days!\\n");
                }
            }
        }
    }
%>

<script>
    showExpiryAlert("<%= expiryMsg.toString() %>");
</script>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Quantity</th>
        <th>Price</th>
        <th>Purchase Date</th>
        <th>Expiry Date</th>
        <th>Actions</th>
    </tr>

<%
    if (items != null && !items.isEmpty()) {
        for (InventoryItem item : items) {
            String rowClass = "";
            if (item.getExpiryDate() != null) {
                LocalDate expiry = item.getExpiryDate().toLocalDate();
                long daysLeft = ChronoUnit.DAYS.between(today, expiry);
                if (daysLeft <= 2) {
                    rowClass = "expiring";
                }
            }
%>
    <tr class="<%= rowClass %>">
        <td><%= item.getId() %></td>
        <td><%= item.getName() %></td>
        <td><%= item.getQuantity() %></td>
        <td><%= item.getPrice() %></td>
        <td><%= item.getPurchaseDate() != null ? sdf.format(item.getPurchaseDate()) : "" %></td>
        <td><%= item.getExpiryDate() != null ? sdf.format(item.getExpiryDate()) : "" %></td>
        <td>
            <a href="editInventory.jsp?id=<%= item.getId() %>" class="btn-edit">✏️ Edit</a>
            <a href="deleteInventory?id=<%= item.getId() %>" class="btn-delete" 
               onclick="return confirm('Are you sure you want to delete this item?');">🗑️ Delete</a>
        </td>
    </tr>
<%
        }
    } else {
%>
    <tr>
        <td colspan="7" style="text-align:center;">No inventory items found.</td>
    </tr>
<%
    }
%>
</table>

<br>
<a href="dashboard.jsp">⬅ Back to Dashboard</a>

</body>
</html>
