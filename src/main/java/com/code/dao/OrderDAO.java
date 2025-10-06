 package com.code.dao;

import com.code.database.DBConnect;
import com.code.entity.CartItem;
import com.code.entity.Order;
import java.sql.*;
import java.util.ArrayList;
import java.util.Base64;
import java.util.List;

public class OrderDAO {
    private Connection conn;

    public OrderDAO(Connection conn) {
        this.conn = conn;
    }

    public OrderDAO() {
        conn = DBConnect.getConnect();
        if (conn == null) System.out.println("OrderDAO: Connection is NULL");
    }
    
    public void addOrder(int userId, int productId, int quantity, double totalPrice) throws SQLException {
        String sql = "INSERT INTO orders (user_id, product_id, quantity, total_price, order_date) VALUES (?, ?, ?, ?, NOW())";

        try (Connection con = DBConnect.getConnect();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ps.setInt(3, quantity);
            ps.setDouble(4, totalPrice);

            ps.executeUpdate(); 
        }
    }
    
    public boolean saveOrder(Order order) {
        String sql = "INSERT INTO orders (user_id, product_id, quantity, total_price) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, order.getUserId());
            ps.setInt(2, order.getProductId());
            ps.setInt(3, order.getQuantity());
            ps.setDouble(4, order.getTotalPrice());

            int rows = ps.executeUpdate();
            return rows > 0; 
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean placeOrder(int userId, List<CartItem> cartItems) throws Exception {
        Connection conn = DBConnect.getConnect();
        try {
            conn.setAutoCommit(false);

            String sqlOrder = "INSERT INTO orders(user_id, order_date, total_amount) VALUES(?,?,?)";
            double totalAmount = cartItems.stream().mapToDouble(
                item -> item.getProduct().getPrice() * item.getQuantity()
            ).sum();

            PreparedStatement psOrder = conn.prepareStatement(sqlOrder, PreparedStatement.RETURN_GENERATED_KEYS);
            psOrder.setInt(1, userId);
            psOrder.setTimestamp(2, new Timestamp(System.currentTimeMillis()));
            psOrder.setDouble(3, totalAmount);
            psOrder.executeUpdate();

            var rs = psOrder.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) orderId = rs.getInt(1);

            String sqlItem = "INSERT INTO order_items(order_id, product_id, quantity, price) VALUES(?,?,?,?)";
            PreparedStatement psItem = conn.prepareStatement(sqlItem);

            for (CartItem item : cartItems) {
                psItem.setInt(1, orderId);
                psItem.setInt(2, item.getProduct().getProductId());
                psItem.setInt(3, item.getQuantity());
                psItem.setDouble(4, item.getProduct().getPrice());
                psItem.addBatch();
            }

            psItem.executeBatch();
            conn.commit();
            return true;

        } catch (Exception e) {
            conn.rollback();
            e.printStackTrace();
            return false;
        } finally {
            conn.close();
        }
    }

    public boolean deleteOrder(int orderId) {
        String sql = "DELETE FROM orders WHERE order_id = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, orderId);
            int rows = ps.executeUpdate();

            if (rows > 0) {
                System.out.println("OrderDAO.deleteOrder: Deleted order_id=" + orderId);
                return true;
            } else {
                System.out.println("OrderDAO.deleteOrder: No order found with order_id=" + orderId);
                return false;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();

        String sql = "SELECT o.order_id, o.user_id, o.product_id, o.quantity, o.total_price, " +
                     "o.order_date, o.status, " +
                     "u.username AS user_name, " +
                     "p.product_name, p.image " +
                     "FROM orders o " +
                     "LEFT JOIN users u ON o.user_id = u.user_id " +
                     "LEFT JOIN products p ON o.product_id = p.product_id " +
                     "ORDER BY o.order_date DESC";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Order o = new Order();
                o.setOrderId(rs.getInt("order_id"));
                o.setUserId(rs.getInt("user_id"));
                o.setProductId(rs.getInt("product_id"));
                o.setQuantity(rs.getInt("quantity"));
                o.setTotalPrice(rs.getDouble("total_price"));
                o.setOrderDate(rs.getString("order_date"));
                o.setStatus(rs.getString("status"));
                o.setUserName(rs.getString("user_name"));
                o.setProductName(rs.getString("product_name"));

                byte[] imgBytes = rs.getBytes("image");
                if (imgBytes != null && imgBytes.length > 0) {
                    String base64Img = Base64.getEncoder().encodeToString(imgBytes);
                    o.setBase64Image(base64Img);
                }

                list.add(o);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    

 
}
