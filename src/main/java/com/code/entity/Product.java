package com.code.entity;

import java.sql.Timestamp;
import java.util.Base64;

public class Product {
    private int productId;
    private String productName;
    private double price;
    private byte[] image;        
    private int categoryId;
    private String description; 
    private Integer subcategoryId; 
    private Timestamp createdAt;
    private boolean isActive;
    private int quantity;

    public Product() {}

    public Product(String productName, double price, byte[] image, int categoryId, Integer subcategoryId, boolean isActive) {
        this.productName = productName;
        this.price = price;
        this.image = image;
        this.categoryId = categoryId;
        this.subcategoryId = subcategoryId;
        this.isActive = isActive;
    }

    public Product(int productId, String productName, double price, byte[] image, int categoryId, Integer subcategoryId, Timestamp createdAt, boolean isActive) {
        this.productId = productId;
        this.productName = productName;
        this.price = price;
        this.image = image;
        this.categoryId = categoryId;
        this.subcategoryId = subcategoryId;
        this.createdAt = createdAt;
        this.isActive = isActive;
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }
    
    public String getDescription() {
        return description;
    }
    public void setDescription(String description) {
        this.description = description;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public byte[] getImage() {
        return image;
    }

    public void setImage(byte[] image) {
        this.image = image;
    }

    public int getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }

    public Integer getSubcategoryId() {
        return subcategoryId;
    }

    public void setSubcategoryId(Integer subcategoryId) {
        this.subcategoryId = subcategoryId;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public boolean isActive() {
        return isActive;
    }

    public void setActive(boolean active) {
        isActive = active;
    }

    private String imageBase64;

    public String getImageBase64() {
        return imageBase64;
    }
    public void setImageBase64(String imageBase64) {
        this.imageBase64 = imageBase64;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}
