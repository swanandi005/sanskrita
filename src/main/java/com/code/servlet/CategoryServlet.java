 package com.code.servlet;

import com.code.dao.CategoryDAO;
import com.code.entity.Category;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/CategoryServlet")
public class CategoryServlet extends HttpServlet {

    private CategoryDAO categoryDAO;

    @Override
    public void init() throws ServletException {
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("addCategory".equalsIgnoreCase(action)) {
            addCategory(request, response);
        }
            }

    private void addCategory(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
    	
    	

        String categoryName = request.getParameter("category_name");
        String parentIdStr = request.getParameter("parent_id");

        Category category = new Category();
        category.setCategoryName(categoryName);
        if (parentIdStr != null && !parentIdStr.isEmpty()) {
            category.setParentId(Integer.parseInt(parentIdStr));
        } else {
            category.setParentId(null); 
        }

        boolean success = categoryDAO.addCategory(category);
        
        System.out.println("addCategory() called: " + categoryName);

        if (success) {
            
            response.sendRedirect("addCategory.jsp?msg=Category added successfully");
        } else {
            request.setAttribute("errorMessage", "Failed to add category. Try again!");
            request.getRequestDispatcher("addCategory.jsp").forward(request, response);
        }
    }
}
