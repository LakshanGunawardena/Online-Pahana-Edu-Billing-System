<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.google.gson.*" %>
<%
  if (session.getAttribute("user") == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pahana Edu - Create Bill</title>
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
        .bill-container {
            background: rgba(0, 0, 0, 0.7);
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.5);
            width: 100%;
            max-width: 600px;
            margin-top: 2rem;
        }
        .bill-container h2 {
            color: #00c4cc;
            text-align: center;
            margin-bottom: 1.5rem;
        }
        .bill-container nav {
            margin-bottom: 1.5rem;
            text-align: center;
        }
        .bill-container nav a {
            color: #00c4cc;
            text-decoration: none;
            transition: color 0.3s;
        }
        .bill-container nav a:hover {
            color: #00a1a7;
        }
        .bill-container form {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }
        .bill-container label {
            color: #00c4cc;
            font-weight: bold;
        }
        .bill-container input, .bill-container textarea {
            padding: 0.5rem;
            border: none;
            border-radius: 5px;
            background: rgba(255, 255, 255, 0.9);
            color: #000;
        }
        .bill-container button {
            padding: 0.75rem;
            background-color: #00c4cc;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .bill-container button:hover {
            background-color: #00a1a7;
        }
        .bill-output {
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
    </style>
</head>
<body>
    <div class="bill-container">
        <h2>Create Bill</h2>
        <nav><a href="dashboard.jsp">Back</a></nav>
        <form method="post" action="bill">
            <label>Customer ID</label>
            <input type="number" name="customerId" min="1" required>
            <label>Items JSON</label>
            <textarea name="items" rows="6" required>[{"itemId":1,"quantity":2}]</textarea>
            <button type="submit">Calculate & Save</button>
            <p class="error"><%= request.getAttribute("error") == null ? "" : request.getAttribute("error") %></p>
        </form>
        <div class="bill-output">
            <%= request.getAttribute("json") == null ? "" : request.getAttribute("json") %>
        </div>
    </div>
</body>
</html>
