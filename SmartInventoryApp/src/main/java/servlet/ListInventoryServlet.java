package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.time.LocalDate;

@WebServlet("/listInventory")
public class ListInventoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1️⃣ Fetch all items from DAO
        List<InventoryItem> items = InventoryDAO.getAllItems();
        request.setAttribute("inventoryList", items); // matches JSP

        // 2️⃣ Expiry alert logic
        StringBuilder alertMessage = new StringBuilder();
        LocalDate today = LocalDate.now();

        if (items != null) {
            for (InventoryItem item : items) {
                if (item.getExpiryDate() != null) {
                    LocalDate expiry = item.getExpiryDate().toLocalDate();
                    long daysLeft = java.time.temporal.ChronoUnit.DAYS.between(today, expiry);
                    if (daysLeft == 2) {
                        alertMessage.append("⚠ Item '")
                                    .append(item.getName())
                                    .append("' expires in 2 days!\n");
                    }
                }
            }
        }

        request.setAttribute("expiryAlert", alertMessage.toString());

        // 3️⃣ Forward to JSP
        request.getRequestDispatcher("listInventory.jsp").forward(request, response);
    }
}
