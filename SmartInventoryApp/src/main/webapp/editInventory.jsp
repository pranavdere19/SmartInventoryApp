<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="servlet.DBUtil" %>
<%@ page import="servlet.InventoryItem" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    InventoryItem item = null;

    try (Connection con = DBUtil.getConnection();
         PreparedStatement ps = con.prepareStatement(
            "SELECT id, name, quantity, price, purchase_date, expiry_date FROM inventory_items WHERE id=?"
         )) {

        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            item = new InventoryItem(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getInt("quantity"),
                rs.getDouble("price"),
                rs.getDate("purchase_date"),
                rs.getDate("expiry_date")
            );
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    if (item == null) {
        out.println("<h3>Item not found.</h3>");
        return;
    }

    // Convert dates to HTML format yyyy-MM-dd
    String purchaseDateStr = (item.getPurchaseDate() != null)
            ? item.getPurchaseDate().toString()
            : "";

    String expiryDateStr = (item.getExpiryDate() != null)
            ? item.getExpiryDate().toString()
            : "";
%>

<html>
<head>
    <title>Edit Inventory Item</title>
</head>
<body>

<h2>Edit Inventory Item</h2>

<form action="editInventory" method="post">
    <input type="hidden" name="id" value="<%= item.getId() %>">

    Name: <input type="text" name="name" value="<%= item.getName() %>" required><br><br>
    Quantity: <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="0" required><br><br>
    Price: <input type="number" step="0.01" name="price" value="<%= item.getPrice() %>" min="0" required><br><br>

    Purchase Date:  
    <input type="date" name="purchaseDate" value="<%= purchaseDateStr %>" required><br><br>

    Expiry Date:  
    <input type="date" name="expiryDate" value="<%= expiryDateStr %>"><br><br>

    <input type="submit" value="Update Item">
</form>

<br>
<a href="listInventory">Back to List</a>

</body>
</html>
