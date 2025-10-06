 package com.code.servlet;

import com.code.dao.ProductDAO;
import com.code.entity.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.OutputStream;

@WebServlet("/ShowImage")
public class ShowImage extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String productIdStr = request.getParameter("productId");
        if(productIdStr == null || productIdStr.isEmpty()){
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Product ID missing");
            return;
        }

        try {
            int productId = Integer.parseInt(productIdStr);
            Product product = productDAO.getProductById(productId);

            if(product != null && product.getImage() != null){
                response.setContentType("image/jpeg"); 
                OutputStream os = response.getOutputStream();
                os.write(product.getImage());
                os.close();
            } else {
                response.sendRedirect("https://via.placeholder.com/300x200/4a6fa5/ffffff?text=No+Image");
            }

        } catch(NumberFormatException e){
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid Product ID");
        }
    }
}
