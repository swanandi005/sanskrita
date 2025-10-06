 package com.code.servlet;

import com.code.dao.ProductDAO;
import com.code.entity.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.InputStream;

@WebServlet("/ProductServlet")
@MultipartConfig(maxFileSize = 1024 * 1024 * 5) // 5MB limit
public class ProductServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("addProduct".equals(action)) {
            addProduct(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action");
        }
    }

    private void addProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String productName = request.getParameter("product_name");
            double price = Double.parseDouble(request.getParameter("price"));
            int categoryId = Integer.parseInt(request.getParameter("category_id"));
            String subcategoryParam = request.getParameter("subcategory_id");
            Integer subcategoryId = (subcategoryParam != null && !subcategoryParam.isEmpty())
                    ? Integer.parseInt(subcategoryParam)
                    : null;

            // Handle image upload
            Part imagePart = request.getPart("image");
            byte[] imageBytes = null;
            if (imagePart != null && imagePart.getSize() > 0) {
                try (InputStream is = imagePart.getInputStream()) {
                    imageBytes = is.readAllBytes();
                }
            }

            // Create Product object
            Product product = new Product();
            product.setProductName(productName);
            product.setPrice(price);
            product.setCategoryId(categoryId);
            product.setSubcategoryId(subcategoryId);
            product.setImage(imageBytes);

            // Insert into database
            boolean added = productDAO.addProduct(product);

            if (added) {
                response.sendRedirect("addProduct.jsp?success=Product added successfully");
            } else {
                request.setAttribute("errorMessage", "Failed to add product.");
                request.getRequestDispatcher("addProduct.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("addProduct.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Optionally handle GET if needed
        response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED, "GET not supported");
    }
}
