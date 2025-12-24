package com.controller;

import java.io.IOException;

import com.dao.UserDAO;
import com.dao.implementation.UserImp;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/CheckEmailController")
public class CheckEmailController extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String email = req.getParameter("email");

        UserDAO dao = new UserImp();

        res.setContentType("text/plain");

        if (dao.emailExists(email)) {
            res.getWriter().write("exists");
        } else {
            res.getWriter().write("ok");
        }
    }
}
