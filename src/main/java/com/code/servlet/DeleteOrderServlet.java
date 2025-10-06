package com.code.servlet;

import com.code.dao.OrderDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteOrderServlet")
public class DeleteOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String orderIdParam = request.getParameter("orderId");

        if (orderIdParam != null && !orderIdParam.isEmpty()) {
            try {
                int orderId = Integer.parseInt(orderIdParam);
                OrderDAO orderDAO = new OrderDAO();
                
                boolean deleted = orderDAO.deleteOrder(orderId);

                if (deleted) {
                    request.getSession().setAttribute("msg", "Order deleted successfully!");
                } else {
                    request.getSession().setAttribute("msg", "Order deletion failed!");
                }

            } catch (NumberFormatException e) {
                e.printStackTrace();
                request.getSession().setAttribute("msg", "Invalid order ID!");
            }
        }

        response.sendRedirect("viewOrders.jsp");
    }
}
