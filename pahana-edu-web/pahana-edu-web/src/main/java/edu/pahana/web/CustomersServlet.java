package edu.pahana.web;

import com.google.gson.JsonObject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "CustomersServlet", urlPatterns = {"/customers"})
public class CustomersServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String json = RestClient.get("customers");
            req.setAttribute("json", json);
            req.getRequestDispatcher("customers.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Error fetching customer data: " + e.getMessage());
            req.getRequestDispatcher("customers.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if ("create".equals(action)) {
            try {
                String accountNumber = req.getParameter("accountNumber");
                String name = req.getParameter("name");
                String address = req.getParameter("address");
                String phone = req.getParameter("phone");

                if (accountNumber == null || name == null || address == null || phone == null ||
                    accountNumber.trim().isEmpty() || name.trim().isEmpty() || address.trim().isEmpty() || phone.trim().isEmpty()) {
                    throw new IllegalArgumentException("All fields are required");
                }

                if (!phone.matches("\\d{7,}")) {
                    throw new IllegalArgumentException("Phone number must be at least 7 digits");
                }

                JsonObject obj = new JsonObject();
                obj.addProperty("accountNumber", accountNumber);
                obj.addProperty("name", name);
                obj.addProperty("address", address);
                obj.addProperty("phone", phone);
                RestClient.post("customers", obj.toString());
                resp.sendRedirect("customers");
            } catch (Exception e) {
                req.setAttribute("error", "Error creating customer: " + e.getMessage());
                req.getRequestDispatcher("customers.jsp").forward(req, resp);
            }
        }
    }
}
