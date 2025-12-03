<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Telasoluna</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
        }
        
        header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        
        header h1 {
            font-size: 24px;
        }
        
        header a {
            color: white;
            text-decoration: none;
            padding: 8px 16px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 5px;
            transition: background 0.3s;
        }
        
        header a:hover {
            background: rgba(255, 255, 255, 0.3);
        }
        
        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }
        
        .welcome-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }
        
        .welcome-card h2 {
            color: #333;
            margin-bottom: 15px;
        }
        
        .user-info {
            background: #f9f9f9;
            padding: 20px;
            border-radius: 5px;
            margin-top: 20px;
        }
        
        .user-info p {
            color: #666;
            margin: 10px 0;
            font-size: 16px;
        }
        
        .user-info strong {
            color: #333;
        }
    </style>
</head>
<body>
    <header>
        <h1>Telasoluna Dashboard</h1>
        <div style="display: flex; gap: 10px; align-items: center;">
            <a href="/telasoluna-app/users" style="background: rgba(255, 255, 255, 0.3); padding: 8px 16px; border-radius: 5px; text-decoration: none; color: white; transition: background 0.3s;">ユーザー一覧</a>
            <a href="/telasoluna-app/auth/logout" style="background: rgba(255, 255, 255, 0.2); padding: 8px 16px; border-radius: 5px; text-decoration: none; color: white; transition: background 0.3s;">Logout</a>
        </div>
    </header>
    
    <div class="container">
        <div class="welcome-card">
            <h2>Welcome, ${username}!</h2>
            <p>You have successfully logged in to the Telasoluna application.</p>
            
            <div class="user-info">
                <p><strong>User ID:</strong> ${user.id}</p>
                <p><strong>Username:</strong> ${user.username}</p>
                <p><strong>Email:</strong> ${user.email}</p>
                <p><strong>Status:</strong> <c:if test="${user.enabled}">Active</c:if><c:if test="${!user.enabled}">Inactive</c:if></p>
            </div>
        </div>
    </div>
</body>
</html>
