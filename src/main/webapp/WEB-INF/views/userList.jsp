<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ユーザー一覧</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 1000px;
            margin: 0 auto;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            color: white;
        }

        .header h1 {
            font-size: 32px;
            font-weight: 600;
        }

        .user-info {
            background: rgba(255, 255, 255, 0.2);
            padding: 12px 20px;
            border-radius: 8px;
            backdrop-filter: blur(10px);
            color: white;
            font-size: 14px;
        }

        .nav-buttons {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }

        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-block;
            text-align: center;
        }

        .btn-primary {
            background: white;
            color: #667eea;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .btn-secondary {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.5);
        }

        .btn-secondary:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
        }

        .table-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
            backdrop-filter: blur(4px);
            padding: 30px;
            margin-top: 20px;
        }

        .table-container h2 {
            color: #667eea;
            margin-bottom: 20px;
            font-size: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        th {
            padding: 15px;
            text-align: left;
            font-weight: 600;
            border: none;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #e0e0e0;
        }

        tbody tr {
            transition: background-color 0.3s ease;
        }

        tbody tr:hover {
            background-color: #f5f5f5;
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        .user-id {
            color: #667eea;
            font-weight: 600;
        }

        .username {
            color: #333;
            font-weight: 500;
        }

        .email {
            color: #666;
            word-break: break-all;
        }

        .status {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
        }

        .status-enabled {
            background: #d4edda;
            color: #155724;
        }

        .status-disabled {
            background: #f8d7da;
            color: #721c24;
        }

        .date {
            color: #999;
            font-size: 13px;
        }

        .empty-message {
            text-align: center;
            color: #999;
            padding: 40px;
            font-size: 16px;
        }

        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .stat-number {
            font-size: 32px;
            font-weight: 700;
            color: #667eea;
        }

        .stat-label {
            color: #666;
            margin-top: 8px;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>ユーザー一覧</h1>
            <div class="user-info">
                ログイン中: <strong>${user.username}</strong>
            </div>
        </div>

        <div class="nav-buttons">
            <a href="/telasoluna-app/dashboard" class="btn btn-secondary">ダッシュボード</a>
            <a href="/telasoluna-app/auth/register" class="btn btn-secondary">新規ユーザー追加</a>
            <a href="/telasoluna-app/auth/logout" class="btn btn-secondary">ログアウト</a>
        </div>

        <div class="stats">
            <div class="stat-card">
                <div class="stat-number">${users.size()}</div>
                <div class="stat-label">総ユーザー数</div>
            </div>
        </div>

        <div class="table-container">
            <h2>登録ユーザー一覧</h2>
            
            <c:choose>
                <c:when test="${empty users}">
                    <div class="empty-message">登録ユーザーがありません</div>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                            <tr>
                                <th style="width: 10%;">ID</th>
                                <th style="width: 20%;">ユーザー名</th>
                                <th style="width: 30%;">メール</th>
                                <th style="width: 15%;">ステータス</th>
                                <th style="width: 25%;">登録日時</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${users}" var="user">
                                <tr>
                                    <td class="user-id">#${user.id}</td>
                                    <td class="username">${user.username}</td>
                                    <td class="email">${user.email}</td>
                                    <td>
                                        <span class="status <c:if test='${user.enabled}'>status-enabled</c:if><c:if test='${!user.enabled}'>status-disabled</c:if>">
                                            <c:choose>
                                                <c:when test="${user.enabled}">有効</c:when>
                                                <c:otherwise>無効</c:otherwise>
                                            </c:choose>
                                        </span>
                                    </td>
                                    <td class="date">
                                        <fmt:formatDate value="${user.createdDate}" pattern="yyyy-MM-dd HH:mm:ss" />
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
