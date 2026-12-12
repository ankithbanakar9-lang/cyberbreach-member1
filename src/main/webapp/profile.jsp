<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.cyberbreach.model.Agent" %>
<%
    Agent profile = (Agent) request.getAttribute("profile");

    if (profile == null) {
        response.sendRedirect("profile");
        return;
    }

    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Agent Profile | CyberBreach</title>
    <style>
        body {
            margin: 0;
            padding: 30px 15px;
            background: #101827;
            color: #e5e7eb;
            font-family: Arial, sans-serif;
        }
        .container {
            max-width: 480px;
            margin: 30px auto;
            padding: 25px;
            background: #1f2937;
            border-radius: 12px;
        }
        h1 { color: #38bdf8; }
        label {
            display: block;
            margin-top: 18px;
            margin-bottom: 7px;
        }
        input {
            box-sizing: border-box;
            width: 100%;
            padding: 12px;
            border: 1px solid #475569;
            border-radius: 6px;
            background: #111827;
            color: white;
        }
        button, .back {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 18px;
            border: none;
            border-radius: 6px;
            background: #0284c7;
            color: white;
            text-decoration: none;
            cursor: pointer;
        }
        .message { margin-top: 15px; }
        .success { color: #4ade80; }
        .error { color: #f87171; }
    </style>
</head>
<body>
<div class="container">
    <h1>Agent Profile</h1>
    <p>Manage your CyberBreach account details.</p>

    <p><strong>Agent ID:</strong> <%= profile.getAgentId() %></p>
    <p><strong>Username:</strong> <%= profile.getUsername() %></p>
    <p><strong>Rank:</strong> <%= profile.getAgentRank() %></p>

    <% if ("1".equals(success)) { %>
        <p class="message success">Profile updated successfully!</p>
    <% } %>

    <% if ("empty".equals(error)) { %>
        <p class="message error">Please fill in all fields.</p>
    <% } else if ("email".equals(error)) { %>
        <p class="message error">Please enter a valid email address.</p>
    <% } else if ("update".equals(error)) { %>
        <p class="message error">Profile update failed.</p>
    <% } %>

    <form action="profile" method="post">
        <label for="displayName">Display Name</label>
        <input type="text" id="displayName" name="displayName"
               value="<%= profile.getDisplayName() %>" required>

        <label for="email">Email Address</label>
        <input type="email" id="email" name="email"
               value="<%= profile.getEmail() %>" required>

        <button type="submit">Save Changes</button>
    </form>

    <a class="back" href="dashboard.jsp">Back to Dashboard</a>
</div>
</body>
</html>
