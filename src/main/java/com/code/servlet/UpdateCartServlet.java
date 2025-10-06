 package com.code.servlet;

import com.code.dao.CartDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateCartServlet")
public class UpdateCartServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int cartId = Integer.parseInt(request.getParameter("cartId"));
            String action = request.getParameter("action");

            CartDAO cartDAO = new CartDAO();
            if ("increase".equals(action)) {
                cartDAO.increaseQuantity(cartId);
            } else if ("decrease".equals(action)) {
                cartDAO.decreaseQuantity(cartId);
            }

            response.sendRedirect("cart.jsp"); 

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp");
        }
    }
}
