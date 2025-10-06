package com.code.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.code.dao.UserDAO;
import com.code.entity.User;

@WebServlet("/user")
public class UserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("register".equals(action)) {
            registerUser(request, response);
        } else if ("login".equals(action)) {
            loginUser(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/loginPage.jsp");
        }
    }

    private void registerUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String phoneNumber = request.getParameter("phoneNumber");
        String email = request.getParameter("email");
        String fullAddress = request.getParameter("fullAddress");

        if (username.isEmpty() || password.isEmpty() || email.isEmpty() || fullAddress.isEmpty()) {
            request.setAttribute("errorMessage", "All fields are required.");
            forwardToRegisterPage(request, response);
            return;
        }

        if (userDAO.isUsernameExists(username)) {
            request.setAttribute("errorMessage", "Username already exists.");
            forwardToRegisterPage(request, response);
            return;
        }

        if (userDAO.isEmailExists(email)) {
            request.setAttribute("errorMessage", "Email already registered.");
            forwardToRegisterPage(request, response);
            return;
        }

        User user = new User(username, password, phoneNumber, email, fullAddress);
        boolean success = userDAO.insertUser(user);

        if (success) {
            request.getSession().setAttribute("successMessage", "Registration successful! Please login.");
            response.sendRedirect("loginPage.jsp");
        } else {
            request.setAttribute("errorMessage", "Registration failed. Try again.");
            forwardToRegisterPage(request, response);
        }
    }

    private void loginUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        System.out.println("---- loginUser called ----");
        System.out.println("Received username: " + username);
        System.out.println("Received password: " + (password != null ? "[PROVIDED]" : "[NULL]"));

        if (username == null || username.isEmpty() || password == null || password.isEmpty()) {
            System.out.println("Username or password is empty!");
            request.setAttribute("errorMessage", "Please enter both username and password.");
            request.getRequestDispatcher("loginPage.jsp").forward(request, response);
            return;
        }

        User user = userDAO.loginUser(username, password);

        if (user != null) {
            System.out.println("User found in database: " + user);
            System.out.println("User ID from DB: " + user.getUserId());

            HttpSession session = request.getSession(true);

            session.setAttribute("loggedInUser", user);
            
            session.setAttribute("userId", user.getUserId());
            
            session.setAttribute("username", user.getUsername());

            System.out.println("Session created: " + session.getId());
            System.out.println("Session attributes set:");
            System.out.println(" - loggedInUser: " + session.getAttribute("loggedInUser"));
            System.out.println(" - userId: " + session.getAttribute("userId"));
            System.out.println(" - username: " + session.getAttribute("username"));

            response.sendRedirect("products.jsp");
        } else {
            System.out.println("Invalid login attempt for username: " + username);
            request.setAttribute("errorMessage", "Invalid username or password.");
            request.getRequestDispatcher("loginPage.jsp").forward(request, response);
        }

        System.out.println("---- loginUser finished ----");
    }

    private void forwardToRegisterPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
}
