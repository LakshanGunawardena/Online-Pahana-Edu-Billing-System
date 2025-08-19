<%@ page contentType="text/html;charset=UTF-8" %>
<%
  if (session.getAttribute("user") == null) {
    response.sendRedirect("login.jsp"); return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pahana Edu - Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css">
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1451187580459-43490279c0fa?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            font-family: 'Arial', sans-serif;
            color: #fff;
        }
        .dashboard-container {
            background: rgba(0, 0, 0, 0.7);
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.5);
            width: 100%;
            max-width: 800px;
            text-align: center;
        }
        .dashboard-container h2 {
            color: #00c4cc;
            margin-bottom: 1.5rem;
        }
        .dashboard-container nav {
            margin-bottom: 1.5rem;
        }
        .dashboard-container nav a {
            color: #00c4cc;
            text-decoration: none;
            margin: 0 1rem;
            transition: color 0.3s;
        }
        .dashboard-container nav a:hover {
            color: #00a1a7;
        }
        .dashboard-container p {
            color: #ccc;
            font-size: 1.1rem;
        }
        .welcome-text {
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <h2>Dashboard</h2>
        <nav>
            <a href="customers">Customers</a> | 
            <a href="items">Items</a> | 
            <a href="bill">Create Bill</a> | 
            <a href="reports">Reports</a> | 
            <a href="help">Help</a> | 
            <a href="logout">Logout</a>
        </nav>
        <p class="welcome-text">Welcome!, <%= session.getAttribute("user") %>!</p>
    </div>
</body>
</html>

