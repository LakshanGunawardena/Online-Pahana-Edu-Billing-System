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

@WebServlet(name = "BillServlet", urlPatterns = {"/bill"})
public class BillServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            req.getRequestDispatcher("bill.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Error loading bill page: " + e.getMessage());
            req.getRequestDispatcher("bill.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String customerIdStr = req.getParameter("customerId");
        String items = req.getParameter("items").trim();

        JsonObject body = new JsonObject();
        try {
            int customerId = Integer.parseInt(customerIdStr);
            if (customerId < 1) {
                throw new IllegalArgumentException("Customer ID must be a positive number");
            }
            body.addProperty("customerId", customerId);
        } catch (NumberFormatException ex) {
            body.addProperty("customerId", 0);
            throw new IllegalArgumentException("Invalid customer ID format");
        }

        try {
            if (items.isEmpty()) {
                throw new IllegalArgumentException("Items JSON cannot be empty");
            }
            JsonElement parsed = JsonParser.parseString(items);
            if (parsed.isJsonArray()) {
                JsonArray itemsArray = parsed.getAsJsonArray();
                if (itemsArray.size() == 0) {
                    throw new IllegalArgumentException("Items array cannot be empty");
                }
                for (JsonElement item : itemsArray) {
                    if (item.isJsonObject()) {
                        JsonObject itemObj = item.getAsJsonObject();
                        if (!itemObj.has("itemId") || !itemObj.has("quantity")) {
                            throw new IllegalArgumentException("Each item must have 'itemId' and 'quantity'");
                        }
                        int itemId = itemObj.get("itemId").getAsInt();
                        int quantity = itemObj.get("quantity").getAsInt();
                        if (itemId <= 0 || quantity <= 0) {
                            throw new IllegalArgumentException("Item ID and quantity must be positive");
                        }
                    } else {
                        throw new IllegalArgumentException("Each item must be a JSON object");
                    }
                }
                body.add("items", itemsArray);
            } else {
                body.add("items", new JsonArray());
                throw new IllegalArgumentException("Items must be a valid JSON array");
            }
        } catch (Exception e) {
            body.add("items", new JsonArray());
            throw new IllegalArgumentException("Invalid items JSON format: " + e.getMessage());
        }

        try {
            String json = RestClient.post("orders", body.toString());
            if (json == null || json.trim().isEmpty()) {
                throw new IllegalArgumentException("No response from server");
            }
            req.setAttribute("json", json);
            req.getRequestDispatcher("bill.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Error processing bill: " + e.getMessage());
            req.getRequestDispatcher("bill.jsp").forward(req, resp);
        }
    }
}
