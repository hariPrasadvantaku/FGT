package com.controller;

import java.io.IOException;
import com.dao.UserDAO;
import com.dao.implementation.UserImp;
import com.pojo.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginController")
public class LoginController extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {

            res.sendRedirect("login.jsp?error=empty");
            return;
        }

        UserDAO dao = new UserImp();
        User user = dao.login(email, password);

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("userId", user.getUserId());
            res.sendRedirect("goal.jsp");
        } else {
            res.sendRedirect("login.jsp?error=invalid");
        }
    }
}
