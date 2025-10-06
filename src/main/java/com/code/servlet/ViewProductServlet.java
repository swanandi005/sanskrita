 package com.code.servlet;

import com.code.dao.ProductDAO;
import com.code.dao.CategoryDAO;
import com.code.entity.Product;
import com.code.entity.Category;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewProductServlet")
public class ViewProductServlet extends HttpServlet {

    private ProductDAO productDAO;
    private CategoryDAO categoryDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String categoryIdParam = request.getParameter("categoryId");
        String subcategoryIdParam = request.getParameter("subcategoryId");

        List<Product> products;

        if (subcategoryIdParam != null) {
            int subId = Integer.parseInt(subcategoryIdParam);
            products = productDAO.getProductsBySubcategory(subId);
        } else if (categoryIdParam != null) {
            int catId = Integer.parseInt(categoryIdParam);
            products = productDAO.getProductsByCategory(catId);
        } else {
            products = productDAO.getAllProducts();
        }

        List<Category> mainCategories = categoryDAO.getParentCategories();

        request.setAttribute("products", products);
        request.setAttribute("mainCategories", mainCategories);

        request.getRequestDispatcher("viewProducts.jsp").forward(request, response);
    }
}
