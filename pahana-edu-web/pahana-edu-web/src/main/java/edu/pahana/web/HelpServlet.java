package edu.pahana.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "HelpServlet", urlPatterns = {"/help"})
public class HelpServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            req.getRequestDispatcher("help.jsp").forward(req, resp);
        } catch (Exception e) {
            resp.setContentType("text/html");
            resp.getWriter().write("<h1>Error</h1><p>Unable to load help page: " + e.getMessage() + "</p>");
        }
    }
}
