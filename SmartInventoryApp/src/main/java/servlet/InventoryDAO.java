package servlet;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

public class InventoryDAO {

    // Fetch all inventory items
    public static List<InventoryItem> getAllItems() {
        List<InventoryItem> items = new ArrayList<>();

        String sql = "SELECT id, name, quantity, price, purchase_date, expiry_date FROM inventory_items";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                InventoryItem item = new InventoryItem();
                item.setId(rs.getInt("id"));
                item.setName(rs.getString("name"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getDouble("price"));
                item.setPurchaseDate(rs.getDate("purchase_date"));
                item.setExpiryDate(rs.getDate("expiry_date"));

                items.add(item);
            }

        } catch (Exception e) {
            System.err.println("❌ Error in InventoryDAO.getAllItems(): " + e.getMessage());
            e.printStackTrace();
        }

        return items; // returns empty list if an error occurred
    }
}
