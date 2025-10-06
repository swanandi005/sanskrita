 package com.code.servlet;

import com.code.dao.ProductDAO;
import com.code.entity.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.OutputStream;

@WebServlet("/ImageServlet")
public class ImageServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        // Initialize ProductDAO
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        if (idParam != null) {
            try {
                int productId = Integer.parseInt(idParam); // Convert to integer
                Product product = productDAO.getProductById(productId);

                if (product != null && product.getImage() != null) {
                    response.setContentType("image/jpeg"); // Set proper MIME type
                    OutputStream os = response.getOutputStream();
                    os.write(product.getImage());
                    os.close();
                    return;
                }

            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        // fallback image if product not found or invalid ID
        response.sendRedirect("assets/no-image.png");
    }
}
