package com.code.servlet;

import com.code.dao.CartDAO;
import com.code.dao.OrderDAO;
import com.code.entity.CartItem;
import com.code.entity.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("---- OrderServlet called ----");

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("loginPage.jsp");
            return;
        }

        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            System.out.println("User not logged in -> redirecting to loginPage.jsp");
            response.sendRedirect("loginPage.jsp");
            return;
        }

        CartDAO cartDAO = new CartDAO();
        List<CartItem> cartItems = cartDAO.getCartItems(userId);

        if (cartItems == null || cartItems.isEmpty()) {
            System.out.println("Cart empty -> redirecting to cart.jsp");
            response.sendRedirect("cart.jsp");
            return;
        }

        OrderDAO orderDAO = new OrderDAO();
        boolean allOrdersSaved = true;

        for (CartItem item : cartItems) {
            try {
                Order order = new Order();
                order.setUserId(userId);
                order.setProductId(item.getProduct().getProductId());
                order.setQuantity(item.getQuantity());
                order.setTotalPrice(item.getProduct().getPrice() * item.getQuantity());

                boolean saved = orderDAO.saveOrder(order);
                if (!saved) {
                    allOrdersSaved = false;
                    System.out.println("Failed to save order for productId=" + item.getProduct().getProductId());
                } else {
                    System.out.println("Order saved: productId=" + item.getProduct().getProductId() + " qty=" + item.getQuantity());
                }
            } catch (Exception e) {
                allOrdersSaved = false;
                e.printStackTrace();
            }
        }

        if (allOrdersSaved) {
            cartDAO.clearCart(userId);
            System.out.println("Orders saved and cart cleared -> redirecting to cart.jsp?success=1");
            response.sendRedirect("cart.jsp?success=1");
        } else {
            System.out.println("Some orders failed -> redirecting to cart.jsp?error=1");
            response.sendRedirect("cart.jsp?error=1");
        }
    }
}
