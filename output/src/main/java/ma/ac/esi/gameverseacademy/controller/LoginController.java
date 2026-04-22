package ma.ac.esi.gameverseacademy.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import ma.ac.esi.gameverseacademy.service.UserService;

@WebServlet("/LoginServlet")
public class LoginController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/index.html");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("uname");
        String password = request.getParameter("psw");

        UserService userService = new UserService();

        try {
            String role = userService.findRole(email, password);

            if (role != null) {
                HttpSession session = request.getSession();
                session.setAttribute("login", email);
                session.setAttribute("role", role);   // "ADMIN" ou "CLIENT"

                if ("ADMIN".equals(role)) {
                    response.sendRedirect(request.getContextPath() + "/admin");
                } else {
                    response.sendRedirect(request.getContextPath() + "/mods");
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/error.html");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/error.html");
        }
    }
}
