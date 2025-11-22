package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.time.LocalDate;

@WebServlet("/addInventory")
public class AddInventoryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String quantityParam = request.getParameter("quantity");
        String priceParam = request.getParameter("price");
        String purchaseDateParam = request.getParameter("purchase_date");
        String expiryDateParam = request.getParameter("expiry_date");

        if (name == null || name.isEmpty() || quantityParam == null || priceParam == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Required fields missing");
            return;
        }

        try {
            int quantity = Integer.parseInt(quantityParam);
            double price = Double.parseDouble(priceParam);

            Date purchaseDate = (purchaseDateParam != null && !purchaseDateParam.isEmpty())
                    ? Date.valueOf(LocalDate.parse(purchaseDateParam))
                    : Date.valueOf(LocalDate.now());

            Date expiryDate = (expiryDateParam != null && !expiryDateParam.isEmpty())
                    ? Date.valueOf(LocalDate.parse(expiryDateParam))
                    : null;

            String sql = "INSERT INTO inventory_items (name, quantity, price, purchase_date, expiry_date) VALUES (?, ?, ?, ?, ?)";

            try (Connection con = DBUtil.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, name);
                ps.setInt(2, quantity);
                ps.setDouble(3, price);
                ps.setDate(4, purchaseDate);
                ps.setDate(5, expiryDate);

                ps.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error");
            return;
        }

        response.sendRedirect(request.getContextPath() + "/listInventory");
    }
}
