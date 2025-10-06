 package com.code.servlet;

import com.code.dao.ProductDAO;
import com.code.entity.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/ProductsServlet")
public class ProductsServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String categoryIdParam = request.getParameter("categoryId");
        String subcategoryIdParam = request.getParameter("subcategoryId");

        List<Product> products;

        if(subcategoryIdParam != null && !subcategoryIdParam.isEmpty()) {
            int subId = Integer.parseInt(subcategoryIdParam);
            products = productDAO.getProductsBySubcategory(subId);
        } else if(categoryIdParam != null && !categoryIdParam.isEmpty()) {
            int catId = Integer.parseInt(categoryIdParam);
            products = productDAO.getProductsByCategory(catId);
        } else {
            products = productDAO.getAllProducts();
        }

        if(products.isEmpty()) {
            out.println("<div class='no-products'>");
            out.println("<i class='fas fa-box-open'></i>");
            out.println("<h3>No Products Found</h3>");
            out.println("<p>There are no products available for the selected category.</p>");
            out.println("<a href='products.jsp' class='btn-primary'><i class='fas fa-th-large me-2'></i>View All Products</a>");
            out.println("</div>");
        } else {
        	for(Product p : products){
        	    out.println("<div class='product-card'>");

        	    out.println("  <div class='product-image-wrapper' style='position:relative;'>");
        	    out.println("    <img src='ImageServlet?id=" + p.getProductId() + "' class='product-image' alt='" + p.getProductName() + "' onerror=\"this.src='https://via.placeholder.com/300x200/4a6fa5/ffffff?text=No+Image'\">");
        	    out.println("    <div class='image-description-overlay'>");
        	    out.println("      <p>" + p.getDescription() + "</p>");
        	    out.println("    </div>");
        	    out.println("  </div>");

        	    out.println("  <div class='product-info'>");
        	    out.println("    <h3 class='product-name'>" + p.getProductName() + "</h3>");
        	    out.println("    <div class='product-price'>₹" + p.getPrice() + "</div>");
        	    out.println("    <button class='btn-cart' onclick='addToCart(" + p.getProductId() + ")'>");
        	    out.println("      <i class='fas fa-shopping-cart me-2'></i> Add to Cart");
        	    out.println("    </button>");
        	    out.println("  </div>");

        	    out.println("</div>");
        	}
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
