package com.code.servlet;

import com.code.dao.CategoryDAO;
import com.code.entity.Category;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/LoadCategoriesServlet")
public class LoadCategoriesServlet extends HttpServlet {

    private CategoryDAO categoryDAO;

    @Override
    public void init() throws ServletException {
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	List<Category> mainCategories = categoryDAO.getAllMainCategoriesWithSub();
        request.setAttribute("categoryList", mainCategories);
        request.getRequestDispatcher("addProduct.jsp").forward(request, response);
    }
}
