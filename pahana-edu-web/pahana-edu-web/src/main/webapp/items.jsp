<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.google.gson.*" %>
<%
  if (session.getAttribute("user") == null) { response.sendRedirect("login.jsp"); return; }
  JsonArray items = null;
  if (request.getAttribute("json") != null && !request.getAttribute("json").toString().trim().isEmpty()) {
      items = JsonParser.parseString(request.getAttribute("json").toString()).getAsJsonArray();
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pahana Edu - Items</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css">
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
            margin: 0;
            font-family: 'Arial', sans-serif;
            color: #fff;
        }
        .items-container {
            background: rgba(0, 0, 0, 0.7);
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.5);
            width: 100%;
            max-width: 600px;
            margin-top: 2rem;
        }
        .items-container h2 {
            color: #00c4cc;
            text-align: center;
            margin-bottom: 1.5rem;
        }
        .items-container nav {
            margin-bottom: 1.5rem;
            text-align: center;
        }
        .items-container nav a {
            color: #00c4cc;
            text-decoration: none;
            transition: color 0.3s;
        }
        .items-container nav a:hover {
            color: #00a1a7;
        }
        .items-container form {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }
        .items-container label {
            color: #00c4cc;
            font-weight: bold;
        }
        .items-container input {
            padding: 0.5rem;
            border: none;
            border-radius: 5px;
            background: rgba(255, 255, 255, 0.9);
            color: #000;
        }
        .items-container button {
            padding: 0.75rem;
            background-color: #00c4cc;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .items-container button:hover {
            background-color: #00a1a7;
        }
        .items-output {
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
        .item-list {
            margin-top: 1rem;
            list-style: none;
            padding: 0;
        }
        .item-list li {
            padding: 0.5rem;
            border-bottom: 1px solid #00c4cc;
        }
    </style>
</head>
<body>
    <div class="items-container">
        <h2>Items</h2>
        <nav><a href="dashboard.jsp">Back</a></nav>
        <form method="post" action="items">
            <input type="hidden" name="action" value="create">
            <label>SKU</label>
            <input type="text" name="sku" required>
            <label>Name</label>
            <input type="text" name="name" required>
            <label>Unit Price</label>
            <input type="number" name="unitPrice" required step="0.01" min="0">
            <button type="submit">Add</button>
            <p class="error"><%= request.getAttribute("error") == null ? "" : request.getAttribute("error") %></p>
        </form>
        <% if (items != null && !items.isEmpty()) { %>
            <ul class="item-list">
                <% for (JsonElement elem : items) {
                    JsonObject item = elem.getAsJsonObject();
                    String sku = item.get("sku").getAsString();
                    String name = item.get("name").getAsString();
                    double unitPrice = item.get("unitPrice").getAsDouble(); %>
                    <li>
                        SKU: <%= sku %> | Name: <%= name %> | Price: Rs.<%= String.format("%.2f", unitPrice) %>
                    </li>
                <% } %>
            </ul>
        <% } %>
        <div class="items-output">
            <%= request.getAttribute("json") == null ? "" : request.getAttribute("json") %>
        </div>
    </div>
</body>
</html>
