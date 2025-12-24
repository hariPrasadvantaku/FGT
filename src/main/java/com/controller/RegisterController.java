package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

import com.dao.UserDAO;
import com.dao.implementation.UserImp;
import com.pojo.User;

@WebServlet("/RegisterController")
public class RegisterController extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirm = req.getParameter("confirmPassword");
        String phone = req.getParameter("phone");

        if (name == null || name.trim().length() < 3 ||
            email == null || password == null ||
            phone == null || phone.length() != 10) {

            res.sendRedirect("index.jsp?error=invalid");
            return;
        }

        if (!password.equals(confirm)) {
            res.sendRedirect("index.jsp?error=pass");
            return;
        }

        UserDAO dao = new UserImp();

        if (dao.emailExists(email)) {
            res.sendRedirect("login.jsp?error=exists");
            return;
        }

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setPhone(phone);

        dao.register(user);

        res.sendRedirect("login.jsp?success=true");
    }
}
