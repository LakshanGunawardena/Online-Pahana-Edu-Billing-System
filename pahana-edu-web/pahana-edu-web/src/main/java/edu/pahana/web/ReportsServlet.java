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

@WebServlet(name = "ReportsServlet", urlPatterns = {"/reports"})
public class ReportsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String type = req.getParameter("type");
        if (type == null) {
            type = "sales-today"; // Default report type
        }

        String json = null;
        try {
            switch (type.toLowerCase()) { // Case-insensitive handling
                case "top-items":
                    json = RestClient.get("items");
                    break;
                case "sales-today":
                default:
                    json = RestClient.get("customers");
                    break;
            }
            JsonArray dataArray = json != null && !json.trim().isEmpty() ? JsonParser.parseString(json).getAsJsonArray() : new JsonArray();
            // Sort by id in descending order to show most recent first
            dataArray.asList().sort((JsonElement a, JsonElement b) -> {
                JsonObject objA = a.getAsJsonObject();
                JsonObject objB = b.getAsJsonObject();
                int idA = objA.has("id") ? objA.get("id").getAsInt() : 0;
                int idB = objB.has("id") ? objB.get("id").getAsInt() : 0;
                return Integer.compare(idB, idA); // Descending order
            });
            req.setAttribute("json", dataArray.toString());
        } catch (Exception e) {
            req.setAttribute("error", "Error generating report: " + e.getMessage());
        }

        req.getRequestDispatcher("reports.jsp").forward(req, resp);
    }
}
