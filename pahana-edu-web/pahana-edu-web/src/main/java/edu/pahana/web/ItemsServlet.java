package edu.pahana.web;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Collections;
import java.util.Comparator;

@WebServlet(name = "ItemsServlet", urlPatterns = {"/items"})
public class ItemsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String json = RestClient.get("items");
            JsonArray itemsArray = json != null && !json.trim().isEmpty() ? JsonParser.parseString(json).getAsJsonArray() : new JsonArray();
            // Sort by id in descending order to show most recent items first (assuming id reflects creation order)
            itemsArray.asList().sort((JsonElement a, JsonElement b) -> {
                JsonObject objA = a.getAsJsonObject();
                JsonObject objB = b.getAsJsonObject();
                int idA = objA.has("id") ? objA.get("id").getAsInt() : 0;
                int idB = objB.has("id") ? objB.get("id").getAsInt() : 0;
                return Integer.compare(idB, idA); // Descending order
            });
            req.setAttribute("json", itemsArray.toString());
            req.getRequestDispatcher("items.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Error fetching item data: " + e.getMessage());
            req.getRequestDispatcher("items.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if ("create".equals(action)) {
            try {
                String sku = req.getParameter("sku");
                String name = req.getParameter("name");
                String unitPriceStr = req.getParameter("unitPrice");

                if (sku == null || name == null || unitPriceStr == null ||
                    sku.trim().isEmpty() || name.trim().isEmpty() || unitPriceStr.trim().isEmpty()) {
                    throw new IllegalArgumentException("All fields are required");
                }

                double unitPrice = 0.0;
                try {
                    unitPrice = Double.parseDouble(unitPriceStr);
                    if (unitPrice < 0) {
                        throw new IllegalArgumentException("Unit price cannot be negative");
                    }
                } catch (NumberFormatException ex) {
                    throw new IllegalArgumentException("Invalid unit price format");
                }

                JsonObject obj = new JsonObject();
                obj.addProperty("sku", sku);
                obj.addProperty("name", name);
                obj.addProperty("unitPrice", unitPrice);
                String response = RestClient.post("items", obj.toString());
                if (response == null || response.contains("error")) {
                    throw new IllegalArgumentException("Server failed to create item: " + (response != null ? response : "No response"));
                }
                resp.sendRedirect("items");
            } catch (Exception e) {
                req.setAttribute("error", "Error creating item: " + e.getMessage());
                req.getRequestDispatcher("items.jsp").forward(req, resp);
            }
        }
    }
}
