
package com.tap.controller;

import java.io.IOException;

import com.tap.DaoImpl.UserDaoImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/editProfile")
public class EditProfileController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int userId = Integer.parseInt(request.getParameter("userId"));
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String password = request.getParameter("password");

        HttpSession session = request.getSession();

        User loggedInUser = (User) session.getAttribute("LoggedInuser");

        if (loggedInUser != null) {

            User user = new User(
                userId,
                username,
                password,
                email,
                phone,
                address,
                loggedInUser.getRole()
            );

            UserDaoImpl userDao = new UserDaoImpl();

            userDao.updateUser(user);

            session.setAttribute("LoggedInuser", user);

            response.sendRedirect("profile.jsp");

        } else {

            response.sendRedirect("login.jsp");
        }
    }
}
