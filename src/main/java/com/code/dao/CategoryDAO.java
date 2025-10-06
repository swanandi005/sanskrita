 package com.code.dao;

import com.code.entity.Category;
import com.code.entity.Product;
import com.code.database.DBConnect;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CategoryDAO {
	
    public List<Category> getAllCategories() {
        List<Category> categories = new ArrayList<>();
        String sql = "SELECT * FROM categories";

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Category cat = new Category();
                cat.setCategoryId(rs.getInt("category_id"));
                cat.setCategoryName(rs.getString("category_name"));
                cat.setParentId(rs.getObject("parent_id") != null ? rs.getInt("parent_id") : null);
                categories.add(cat);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return categories;
    }
    
    public List<Product> getProductsBySubcategory(int subcategoryId) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT product_id, product_name, price, image, category_id, subcategory_id, created_at " +
                     "FROM products WHERE subcategory_id = ? AND is_active = 1";

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, subcategoryId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Product p = new Product();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setPrice(rs.getDouble("price"));
                    p.setImage(rs.getBytes("image"));
                    p.setCategoryId(rs.getInt("category_id"));

                    int subId = rs.getInt("subcategory_id");
                    if (!rs.wasNull()) {
                        p.setSubcategoryId(subId);
                    } else {
                        p.setSubcategoryId(null);
                    }

                    p.setCreatedAt(rs.getTimestamp("created_at"));
                    p.setActive(true);
                    products.add(p);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return products;
    }

    public List<Category> getAllMainCategoriesWithSub() {
        List<Category> mainCategories = new ArrayList<>();
        String sqlMain = "SELECT * FROM categories WHERE parent_id IS NULL";

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement psMain = conn.prepareStatement(sqlMain);
             ResultSet rsMain = psMain.executeQuery()) {

            while (rsMain.next()) {
                Category mainCat = new Category();
                mainCat.setCategoryId(rsMain.getInt("category_id"));
                mainCat.setCategoryName(rsMain.getString("category_name"));
                mainCat.setParentId(null);

                List<Category> subCats = getSubCategories(mainCat.getCategoryId());
                mainCat.setSubcategories(subCats);

                mainCategories.add(mainCat);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return mainCategories;
    }

    public List<Category> getSubCategories(int parentId) {
        List<Category> subcategories = new ArrayList<>();
        String sql = "SELECT * FROM categories WHERE parent_id = ?";

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, parentId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Category sub = new Category();
                    sub.setCategoryId(rs.getInt("category_id"));
                    sub.setCategoryName(rs.getString("category_name"));
                    sub.setParentId(rs.getObject("parent_id") != null ? rs.getInt("parent_id") : null);
                    subcategories.add(sub);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return subcategories;
    }

    public boolean addCategory(Category category) {
        String sql = "INSERT INTO categories (category_name, parent_id) VALUES (?, ?)";

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, category.getCategoryName());
            if (category.getParentId() != null) {
                ps.setInt(2, category.getParentId());
            } else {
                ps.setNull(2, Types.INTEGER);
            }

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Category getCategoryById(int id) {
        String sql = "SELECT * FROM categories WHERE category_id = ?";
        Category cat = null;

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    cat = new Category();
                    cat.setCategoryId(rs.getInt("category_id"));
                    cat.setCategoryName(rs.getString("category_name"));
                    cat.setParentId(rs.getObject("parent_id") != null ? rs.getInt("parent_id") : null);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return cat;
    }

    public boolean updateCategory(Category category) {
        String sql = "UPDATE categories SET category_name = ?, parent_id = ? WHERE category_id = ?";

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, category.getCategoryName());
            if (category.getParentId() != null) {
                ps.setInt(2, category.getParentId());
            } else {
                ps.setNull(2, Types.INTEGER);
            }
            ps.setInt(3, category.getCategoryId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteCategory(int id) {
        String sql = "DELETE FROM categories WHERE category_id = ?";

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }   
    
    public List<Category> getParentCategories() {
        List<Category> parentCategories = new ArrayList<>();
        String sql = "SELECT * FROM categories WHERE parent_id IS NULL";

        try (Connection conn = DBConnect.getConnect();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Category cat = new Category();
                cat.setCategoryId(rs.getInt("category_id"));
                cat.setCategoryName(rs.getString("category_name"));
                cat.setParentId(null); 
                parentCategories.add(cat);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return parentCategories;
    }
 
}
