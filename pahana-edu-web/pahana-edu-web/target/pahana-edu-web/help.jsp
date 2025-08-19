<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Date, java.text.SimpleDateFormat" %>
<%
  if (session.getAttribute("user") == null) { response.sendRedirect("login.jsp"); return; }
  SimpleDateFormat sdf = new SimpleDateFormat("MMMM dd, yyyy hh:mm a z");
  String currentDateTime = sdf.format(new Date());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Help & User Guide - Pahana Edu</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css">
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1516321318423-f06f85e504b3?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
            background-size: cover;
            color: #333;
            font-family: 'Arial', sans-serif;
            margin: 0;
        }
        .help-container {
            max-width: 800px;
            margin: 2rem auto;
            background: rgba(255, 255, 255, 0.9);
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
        }
        .note {
            background: #f7f7ff;
            padding: 1rem;
            border-left: 4px solid #8a8aff;
            margin: 1rem 0;
            border-radius: 5px;
        }
        .kbd {
            border: 1px solid #ccc;
            padding: 0.2rem 0.5rem;
            border-radius: 4px;
            font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
            background: #f0f0f0;
        }
        nav {
            margin-bottom: 1.5rem;
            text-align: center;
        }
        nav a {
            color: #00c4cc;
            text-decoration: none;
            margin: 0 1rem;
            transition: color 0.3s;
        }
        nav a:hover {
            color: #00a1a7;
        }
        h1, h2 {
            color: #00c4cc;
        }
        h2 { margin-top: 2rem; }
        ul, ol { padding-left: 2rem; }
        pre {
            background: #1e1e1e;
            color: #d4d4d4;
            padding: 1rem;
            border-radius: 5px;
            overflow-x: auto;
        }
        details > summary {
            cursor: pointer;
            padding: 0.5rem;
            background: #f0f0f0;
            border-radius: 5px;
            margin: 0.5rem 0;
        }
        details[open] > summary {
            background: #e0e0e0;
        }
        .toc {
            margin: 1rem 0;
            padding: 1rem;
            background: #f9f9f9;
            border-radius: 5px;
        }
        .toc a {
            display: block;
            margin: 0.5rem 0;
            color: #00c4cc;
            text-decoration: none;
        }
        .toc a:hover {
            text-decoration: underline;
        }
        .no-print {
            margin-top: 2rem;
            text-align: center;
        }
        button {
            padding: 0.75rem 1.5rem;
            background-color: #00c4cc;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        button:hover {
            background-color: #00a1a7;
        }
        @media print {
            nav, .no-print, .toc { display: none !important; }
            body { background: none; font-size: 12pt; }
            h1, h2, h3 { page-break-after: avoid; color: #000; }
            pre, code { white-space: pre-wrap; background: #f0f0f0; color: #000; }
            .help-container { box-shadow: none; padding: 0; }
        }
    </style>
</head>
<body>
    <div class="help-container">
        <nav class="no-print">
            <a href="dashboard.jsp">Dashboard</a> |
            <a href="customers">Customers</a> |
            <a href="items">Items</a> |
            <a href="bill">Create Bill</a> |
            <a href="reports">Reports</a> |
            <a href="logout">Logout</a>
        </nav>

        <h1>Pahana Edu – Help & User Guide</h1>
        <p class="note">This guide explains how to log in, manage customers and items, create bills (orders), view reports, and troubleshoot common issues. Use the <span class="kbd">Ctrl</span> + <span class="kbd">P</span> shortcut to print. Last updated: <%= currentDateTime %>.</p>

        <div class="toc">
            <h3>Table of Contents</h3>
            <a href="#login">1) Login</a>
            <a href="#customers">2) Customers</a>
            <a href="#items">3) Items</a>
            <a href="#billing">4) Create Bill</a>
            <a href="#reports">5) Reports</a>
            <a href="#troubleshoot">6) Troubleshooting</a>
            <a href="#about">7) About</a>
        </div>

        <h2 id="login">1) Login</h2>
        <ul>
            <li>Open the application. The login screen appears.</li>
            <li>Default credentials (for demo/testing): <strong>admin / admin123</strong>.</li>
            <li>On success, you are redirected to the <em>Dashboard</em>.</li>
        </ul>

        <h2 id="customers">2) Customers</h2>
        <p>Use <em>Customers</em> to add and view student/parent accounts.</p>
        <ol>
            <li>Go to <em>Customers</em> → fill <strong>Account #, Name, Address, Phone</strong>.</li>
            <li>Click <strong>Add</strong> to save. The list updates below.</li>
        </ol>

        <h2 id="items">3) Items</h2>
        <p>Use <em>Items</em> to manage products (books, stationery, services).</p>
        <ol>
            <li>Go to <em>Items</em> → fill <strong>SKU, Name, Unit Price</strong>.</li>
            <li>Click <strong>Add</strong>. The list updates below.</li>
        </ol>

        <h2 id="billing">4) Create Bill</h2>
        <p>Use <em>Create Bill</em> to make an order and auto-calculate totals.</p>
        <ol>
            <li>Enter a valid <strong>Customer ID</strong> (see Customers list).</li>
            <li>Provide <strong>Items JSON</strong> like:
                <pre>[{"itemId":1,"quantity":2},{"itemId":2,"quantity":1}]</pre>
            </li>
            <li>Click <strong>Calculate & Save</strong>. The service creates the order in a transaction and returns the computed total.</li>
        </ol>

        <h2 id="reports">5) Reports</h2>
        <p>Use <em>Reports</em> for quick summaries (sample stubs are included and can be extended to daily sales, top items, etc.).</p>

        <h2 id="troubleshoot">6) Troubleshooting</h2>
        <details>
            <summary>Can’t connect to database</summary>
            <ul>
                <li>Start XAMPP → MySQL; import <code>db/mysql-schema.sql</code>.</li>
                <li>Update <code>pahana-edu-service/src/main/resources/db.properties</code> with your MySQL username/password.</li>
            </ul>
        </details>
        <details>
            <summary>Service not reachable</summary>
            <ul>
                <li>Run the <strong>service</strong> project first; test <code>/api/health</code> returns <code>OK</code>.</li>
                <li>If you changed ports, update the web client VM option: <code>-Dservice.base=http://localhost:8080/pahana-edu-service/api/</code></li>
            </ul>
        </details>
        <details>
            <summary>GlassFish port 8080 is busy</summary>
            <ul>
                <li>Stop other servers on 8080 or change GlassFish HTTP listener port.</li>
            </ul>
        </details>

        <h2 id="about">7) About</h2>
        <ul>
            <li>Architecture: 3-tier (JSP/Servlet) → REST (JAX-RS) → MySQL (DAO/DTO).</li>
            <li>Print-friendly page; works offline after load.</li>
        </ul>

        <div class="no-print">
            <button onclick="window.print()">Print this page</button>
        </div>
    </div>
</body>
</html>
