package com.code.servlet;

import com.code.dao.CartDAO;
import com.code.database.DBConnect;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        processRequest(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        if (userId == null) {
            response.getWriter().write("{\"success\": false, \"message\": \"NOT_LOGGED_IN\"}");
            return;
        }

        String productIdParam = request.getParameter("productId");
        if (productIdParam == null) {
            response.getWriter().write("{\"success\": false, \"message\": \"Missing productId\"}");
            return;
        }

        int productId = Integer.parseInt(productIdParam);
        CartDAO cartDAO = new CartDAO(DBConnect.getConnect());

        boolean added = cartDAO.addToCart(userId, productId, 1);

        if (added) {
            int count = cartDAO.getCartCount(userId);
            response.getWriter().write("{\"success\": true, \"cartCount\": " + count + "}");
        } else {
            response.getWriter().write("{\"success\": false, \"message\": \"Failed to add product\"}");
        }
    }
}
