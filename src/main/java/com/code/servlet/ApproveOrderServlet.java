 package com.code.servlet;

import com.code.dao.OrderDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/ApproveOrderServlet")
public class ApproveOrderServlet extends HttpServlet {

    private OrderDAO orderDAO;

    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String orderIdParam = request.getParameter("orderId");

        if(orderIdParam != null && !orderIdParam.isEmpty()) {
            try {
                int orderId = Integer.parseInt(orderIdParam);

                boolean deleted = orderDAO.deleteOrder(orderId);

                if(deleted) {
                    request.getSession().setAttribute("successMsg", "Order approved successfully!");
                } else {
                    request.getSession().setAttribute("errorMsg", "Failed to approve order.");
                }

            } catch (NumberFormatException e) {
                request.getSession().setAttribute("errorMsg", "Invalid Order ID.");
                e.printStackTrace();
            }
        } else {
            request.getSession().setAttribute("errorMsg", "Order ID is missing.");
        }
        response.sendRedirect("viewOrders.jsp");
    }
}
