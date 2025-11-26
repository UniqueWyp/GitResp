<%--
  Created by IntelliJ IDEA.
  User: 18586
  Date: 2025/11/12
  Time: 20:48
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>First JSP页面</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            line-height: 1.6;
        }
        .success {
            color: green;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <h1>First JSP页面</h1>
    <p class="success">成功跳转到这个first.jsp页面</p>
    <p>中文测试：你好，世界！</p>
    <p>中英文混合：Hello 世界！</p>
    <p>当前时间：<%= new java.util.Date() %></p>
    
    <hr>
    <h2>编码测试链接</h2>
    <ul>
        <li><a href="/testJspEncoding">JSP编码测试页面</a></li>
        <li><a href="/testEncoding">控制台编码测试</a></li>
        <li><a href="/testDirectOutput">直接输出测试</a></li>
        <li><a href="/systemInfo">系统编码信息</a></li>
    </ul>
</body>
</html>
