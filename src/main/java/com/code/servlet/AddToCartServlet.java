 package com.code.servlet;

import com.code.dao.CartDAO;
import com.code.database.DBConnect;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("loginPage.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = 1; 
            CartDAO cartDAO = new CartDAO(DBConnect.getConnect());

            boolean added = cartDAO.addToCart(userId, productId, quantity);

            if (added) {
                response.sendRedirect("cart.jsp");
            } else {
                response.sendRedirect("products.jsp?error=CouldNotAdd");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("products.jsp?error=Exception");
        }
    }
}
