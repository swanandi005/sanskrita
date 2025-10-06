package com.code.dao;

import com.code.database.DBConnect;
import com.code.entity.Product;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {

    public ProductDAO(Connection connect) {
        
    }

    public ProductDAO() {
       
    }
    
    public boolean addProduct(Product product) {
        String sql = "INSERT INTO products (product_name, price, image, category_id, subcategory_id, description, is_active, created_at) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnect.getConnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, product.getProductName());
            ps.setDouble(2, product.getPrice());

            if (product.getImage() != null) {
                ps.setBytes(3, product.getImage());
            } else {
                ps.setNull(3, Types.BLOB);
            }

            ps.setInt(4, product.getCategoryId());

            if (product.getSubcategoryId() != null) {
                ps.setInt(5, product.getSubcategoryId());
            } else {
                ps.setNull(5, Types.INTEGER);
            }

            ps.setString(6, product.getDescription());
            ps.setBoolean(7, true); // is_active
            ps.setTimestamp(8, new Timestamp(System.currentTimeMillis()));

            int rows = ps.executeUpdate();
            System.out.println("DEBUG: Rows inserted = " + rows);
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE is_active = TRUE";

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToProduct(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public List<Product> getProductsByCategory(int categoryId) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE category_id = ?";

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, categoryId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToProduct(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Product> getProductsBySubcategory(int subcategoryId) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE subcategory_id = ? AND is_active = TRUE";

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, subcategoryId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                products.add(mapResultSetToProduct(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }

    private Product mapResultSetToProduct(ResultSet rs) throws SQLException {
        Product product = new Product();
        product.setProductId(rs.getInt("product_id"));
        product.setProductName(rs.getString("product_name"));
        product.setPrice(rs.getDouble("price"));
        product.setImage(rs.getBytes("image"));
        product.setCategoryId(rs.getInt("category_id"));
        product.setSubcategoryId(rs.getObject("subcategory_id") != null ? rs.getInt("subcategory_id") : null);
        product.setDescription(rs.getString("description")); 
        product.setCreatedAt(rs.getTimestamp("created_at"));
        product.setActive(rs.getBoolean("is_active"));
        return product;
    }

    public Product getProductById(int productId) {
        String sql = "SELECT * FROM products WHERE product_id = ?";
        Product product = null;

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, productId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    product = mapResultSetToProduct(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return product;
    }
}
