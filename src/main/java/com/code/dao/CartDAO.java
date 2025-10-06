package com.code.dao;

import com.code.database.DBConnect;
import com.code.entity.CartItem;
import com.code.entity.Product;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {
    private Connection conn;

    public CartDAO(Connection conn) {
        this.conn = conn;
    }

    public CartDAO() {
        this.conn = DBConnect.getConnect();
        System.out.println("DEBUG: CartDAO connection is " + (conn != null ? "OK" : "NULL"));
    }    

    public boolean addToCart(int userId, int productId) {
        try {
            String sql = "INSERT INTO cart(userId, productId, quantity) VALUES(?, ?, 1) " +
                         "ON DUPLICATE KEY UPDATE quantity = quantity + 1";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public int getCartCount(int userId) {
        try {
            String sql = "SELECT COALESCE(SUM(quantity),0) FROM cart WHERE userId=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }
    
    public void clearCart(int userId) {
        Connection conn = DBConnect.getConnect();
        String sql = "DELETE FROM cart WHERE userId=?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.executeUpdate();
            ps.close();
            conn.close();
        } catch(Exception e) {
            e.printStackTrace();
        }
    }
    
    public List<CartItem> getCartItems(int userId) {
        List<CartItem> list = new ArrayList<>();

        try {
            String sql = "SELECT c.cartId, c.productId, c.quantity, " +
                         "p.product_name, p.price, p.image " +
                         "FROM cart c " +
                         "JOIN products p ON c.productId = p.product_id " +
                         "WHERE c.userId = ?";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Product p = new Product();
                p.setProductId(rs.getInt("productId"));
                p.setProductName(rs.getString("product_name"));
                p.setPrice(rs.getDouble("price"));
                p.setImage(rs.getBytes("image"));

                CartItem item = new CartItem();
                item.setCartId(rs.getInt("cartId"));
                item.setProduct(p);
                item.setQuantity(rs.getInt("quantity"));

                list.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    public boolean updateCartQuantity(int userId, int productId, int quantity) {
        try {
            String sql = "UPDATE cart SET quantity=? WHERE userId=? AND productId=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, quantity);
            ps.setInt(2, userId);
            ps.setInt(3, productId);
            int rows = ps.executeUpdate();
            ps.close();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean removeItem(int userId, int productId) {
        try {
            String sql = "DELETE FROM cart WHERE userId=? AND productId=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            int rows = ps.executeUpdate();
            ps.close();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean removeAllByUser(int userId) {
        try {
            String sql = "DELETE FROM cart WHERE userId=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            int rows = ps.executeUpdate();
            ps.close();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean removeByCartId(int cartId) {
        try {
            String sql = "DELETE FROM cart WHERE cartId=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, cartId);
            int rows = ps.executeUpdate();
            ps.close();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean increaseQuantity(int cartId) {
        try {
            String sql = "UPDATE cart SET quantity = quantity + 1 WHERE cartId=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, cartId);
            int rows = ps.executeUpdate();
            ps.close();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean decreaseQuantity(int cartId) {
        try {
            String sql = "UPDATE cart SET quantity = CASE WHEN quantity > 1 THEN quantity - 1 ELSE 1 END WHERE cartId=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, cartId);
            int rows = ps.executeUpdate();
            ps.close();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean addToCart(int userId, int productId, int quantity) {
        try {
            String sql = "INSERT INTO cart(userId, productId, quantity) VALUES(?,?,?) " +
                         "ON DUPLICATE KEY UPDATE quantity = quantity + ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ps.setInt(3, quantity);
            ps.setInt(4, quantity);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

  
}
