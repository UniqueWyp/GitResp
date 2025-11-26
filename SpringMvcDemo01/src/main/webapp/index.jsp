<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>SpringMvcDemo01 - 首页</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            line-height: 1.6;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            border-bottom: 2px solid #4CAF50;
            padding-bottom: 10px;
        }
        .test-section {
            margin: 20px 0;
            padding: 15px;
            background: #f9f9f9;
            border-left: 4px solid #4CAF50;
        }
        .success {
            color: #4CAF50;
            font-weight: bold;
        }
        .nav-links {
            list-style: none;
            padding: 0;
        }
        .nav-links li {
            margin: 10px 0;
        }
        .nav-links a {
            display: block;
            padding: 10px 15px;
            background: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            transition: background 0.3s;
        }
        .nav-links a:hover {
            background: #45a049;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>SpringMvcDemo01 - 中文编码测试项目</h1>
        
        <div class="test-section">
            <h2>编码测试内容</h2>
            <p class="success">✓ 静态中文内容：你好，世界！</p>
            <p class="success">✓ 中英文混合：Hello 世界！Welcome to Spring MVC</p>
            <p class="success">✓ 特殊字符测试：版权 © 注册商标 ® 商标 ™</p>
            <p class="success">✓ 动态内容：当前时间：<%= new java.util.Date() %></p>
        </div>
        
        <div class="test-section">
            <h2>测试功能</h2>
            <ul class="nav-links">
                <li><a href="/test2">测试FirstController跳转</a></li>
                <li><a href="/testJspEncoding">JSP页面编码测试</a></li>
                <li><a href="/testEncoding">控制台输出编码测试</a></li>
                <li><a href="/testDirectOutput">直接输出编码测试</a></li>
                <li><a href="/testParamEncoding?name=张三&message=这是一条中文测试消息">请求参数编码测试</a></li>
                <li><a href="/systemInfo">查看系统编码信息</a></li>
            </ul>
        </div>
        
        <div class="test-section">
            <h2>编码配置状态</h2>
            <p><strong>页面编码：</strong> UTF-8 ✓</p>
            <p><strong>Spring MVC过滤器：</strong> 已配置 ✓</p>
            <p><strong>Maven编译编码：</strong> UTF-8 ✓</p>
            <p><strong>系统默认字符集：</strong> <%= java.nio.charset.Charset.defaultCharset().name() %></p>
        </div>
        
        <div class="test-section">
            <h2>说明</h2>
            <p>如果所有中文内容都能正常显示，说明项目的UTF-8编码配置正确。</p>
            <p>如果出现乱码，请检查控制台输出和系统编码信息进行调试。</p>
        </div>
    </div>
</body>
</html>
