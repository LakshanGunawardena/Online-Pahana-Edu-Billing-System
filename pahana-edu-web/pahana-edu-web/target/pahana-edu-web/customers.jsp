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
    <title>Pahana Edu - Customers</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css">
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1507842217343-583bb7270b66?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
            margin: 0;
            font-family: 'Arial', sans-serif;
            color: #fff;
        }
        .customers-container {
            background: rgba(0, 0, 0, 0.7);
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.5);
            width: 100%;
            max-width: 600px;
            margin-top: 2rem;
        }
        .customers-container h2 {
            color: #00c4cc;
            text-align: center;
            margin-bottom: 1.5rem;
        }
        .customers-container nav {
            margin-bottom: 1.5rem;
            text-align: center;
        }
        .customers-container nav a {
            color: #00c4cc;
            text-decoration: none;
            transition: color 0.3s;
        }
        .customers-container nav a:hover {
            color: #00a1a7;
        }
        .customers-container form {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }
        .customers-container label {
            color: #00c4cc;
            font-weight: bold;
        }
        .customers-container input {
            padding: 0.5rem;
            border: none;
            border-radius: 5px;
            background: rgba(255, 255, 255, 0.9);
            color: #000;
        }
        .customers-container button {
            padding: 0.75rem;
            background-color: #00c4cc;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .customers-container button:hover {
            background-color: #00a1a7;
        }
        .customers-output {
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
        }
    </style>
</head>
<body>
    <div class="customers-container">
        <h2>Customers</h2>
        <nav><a href="dashboard.jsp">Back</a></nav>
        <form method="post" action="customers">
            <input type="hidden" name="action" value="create">
            <label>Account #</label>
            <input type="text" name="accountNumber" required>
            <label>Name</label>
            <input type="text" name="name" required>
            <label>Address</label>
            <input type="text" name="address" required>
            <label>Phone</label>
            <input type="tel" name="phone" required pattern="\d{7,}">
            <button type="submit">Add</button>
            <p class="error"><%= request.getAttribute("error") == null ? "" : request.getAttribute("error") %></p>
        </form>
        <div class="customers-output">
            <%= request.getAttribute("json") == null ? "" : request.getAttribute("json") %>
        </div>
    </div>
</body>
</html>
