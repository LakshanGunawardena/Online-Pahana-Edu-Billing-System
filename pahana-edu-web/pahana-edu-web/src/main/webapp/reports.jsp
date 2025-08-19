 <%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.google.gson.*" %>
<%
  if (session.getAttribute("user") == null) { response.sendRedirect("login.jsp"); return; }
  JsonArray reportData = null;
  if (request.getAttribute("json") != null && !request.getAttribute("json").toString().trim().isEmpty()) {
      reportData = JsonParser.parseString(request.getAttribute("json").toString()).getAsJsonArray();
  }
  String reportType = request.getParameter("type") != null ? request.getParameter("type") : "sales-today";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pahana Edu - Reports</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css">
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1516321318423-f06f85e504b3?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
            margin: 0;
            font-family: 'Arial', sans-serif;
            color: #fff;
        }
        .reports-container {
            background: rgba(0, 0, 0, 0.7);
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.5);
            width: 100%;
            max-width: 600px;
            margin-top: 2rem;
        }
        .reports-container h2 {
            color: #00c4cc;
            text-align: center;
            margin-bottom: 1.5rem;
        }
        .reports-container nav {
            margin-bottom: 1.5rem;
            text-align: center;
        }
        .reports-container nav a {
            color: #00c4cc;
            text-decoration: none;
            transition: color 0.3s;
        }
        .reports-container nav a:hover {
            color: #00a1a7;
        }
        .reports-container ul {
            list-style-type: none;
            padding: 0;
        }
        .reports-container ul li {
            margin: 0.5rem 0;
        }
        .reports-container ul li a {
            color: #00c4cc;
            text-decoration: none;
            padding: 0.5rem;
            display: block;
            border-radius: 5px;
            transition: background-color 0.3s;
        }
        .reports-container ul li a:hover {
            background-color: rgba(0, 196, 204, 0.2);
        }
        .report-output {
            margin-top: 2rem;
            padding: 1rem;
            background: rgba(0, 0, 0, 0.9);
            border-radius: 5px;
            color: #00c4cc;
            font-family: 'Courier New', Courier, monospace;
            white-space: pre-wrap;
            text-align: left;
            max-height: 200px;
            overflow-y: auto;
        }
        .error {
            color: #ff3333;
            text-align: center;
            margin-top: 1rem;
            padding: 0.5rem;
            background: rgba(255, 0, 0, 0.1);
            border-radius: 5px;
        }
        .data-list {
            margin-top: 1rem;
            list-style: none;
            padding: 0;
        }
        .data-list li {
            padding: 0.5rem;
            border-bottom: 1px solid #00c4cc;
        }
    </style>
</head>
<body>
    <div class="reports-container">
        <h2>Reports</h2>
        <nav><a href="dashboard.jsp">Back</a></nav>
        <ul>
            <li><a href="reports?type=sales-today">Sales Today</a></li>
            <li><a href="reports?type=top-items">Top Items</a></li>
        </ul>
        <hr/>
        <% if (reportData != null && !reportData.isEmpty()) { %>
            <ul class="data-list">
                <% for (JsonElement elem : reportData) {
                    JsonObject data = elem.getAsJsonObject();
                    if ("sales-today".equals(reportType)) { %>
                        <li>
                            Account #: <%= data.get("accountNumber").getAsString() %> | Name: <%= data.get("name").getAsString() %> | Address: <%= data.get("address").getAsString() %> | Phone: <%= data.get("phone").getAsString() %>
                        </li>
                    <% } else if ("top-items".equals(reportType)) { %>
                        <li>
                            SKU: <%= data.get("sku").getAsString() %> | Name: <%= data.get("name").getAsString() %> | Unit Price: Rs.<%= String.format("%.2f", data.get("unitPrice").getAsDouble()) %>
                        </li>
                    <% } %>
                <% } %>
            </ul>
        <% } %>
        <div class="report-output">
            <%= request.getAttribute("json") == null ? "" : request.getAttribute("json") %>
        </div>
        <p class="error"><%= request.getAttribute("error") == null ? "" : request.getAttribute("error") %></p>
    </div>
</body>
</html>

</xaiArtifact>

