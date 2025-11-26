<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.nio.charset.Charset" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>JSP页面编码测试</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            line-height: 1.6;
        }
        .test-section {
            margin: 20px 0;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        .success {
            color: green;
            font-weight: bold;
        }
        .error {
            color: red;
            font-weight: bold;
        }
        .info {
            background-color: #f0f8ff;
            padding: 10px;
            border-radius: 3px;
        }
    </style>
</head>
<body>
    <h1>JSP页面编码测试</h1>
    
    <div class="test-section">
        <h2>1. 静态中文内容测试</h2>
        <p>静态中文：这是一个静态的中文测试文本。</p>
        <p>中英文混合：Hello 世界！Welcome to 编码测试。</p>
        <p>特殊字符：版权 © 注册商标 ® 商标 ™</p>
    </div>
    
    <div class="test-section">
        <h2>2. 从控制器传递的中文数据测试</h2>
        <p><strong>中文消息：</strong> <span class="<%= request.getAttribute("chineseMessage") != null ? "success" : "error" %>">
            <%= request.getAttribute("chineseMessage") != null ? request.getAttribute("chineseMessage") : "数据未传递" %>
        </span></p>
        
        <p><strong>中英文混合：</strong> <span class="<%= request.getAttribute("mixedMessage") != null ? "success" : "error" %>">
            <%= request.getAttribute("mixedMessage") != null ? request.getAttribute("mixedMessage") : "数据未传递" %>
        </span></p>
        
        <p><strong>特殊字符：</strong> <span class="<%= request.getAttribute("specialChars") != null ? "success" : "error" %>">
            <%= request.getAttribute("specialChars") != null ? request.getAttribute("specialChars") : "数据未传递" %>
        </span></p>
    </div>
    
    <div class="test-section">
        <h2>3. JSP表达式中文测试</h2>
        <% 
            String dynamicChinese = "这是通过JSP脚本动态生成的中文内容";
            String dynamicMixed = "Dynamic 中文混合内容";
        %>
        <p><strong>动态中文：</strong> <span class="success"><%= dynamicChinese %></span></p>
        <p><strong>动态混合：</strong> <span class="success"><%= dynamicMixed %></span></p>
    </div>
    
    <div class="test-section">
        <h2>4. 系统编码信息</h2>
        <div class="info">
            <p><strong>JSP页面编码：</strong> UTF-8</p>
            <p><strong>系统默认字符集：</strong> <%= Charset.defaultCharset().name() %></p>
            <p><strong>文件编码属性：</strong> <%= System.getProperty("file.encoding") %></p>
            <p><strong>当前时间：</strong> <%= new java.util.Date() %></p>
        </div>
    </div>
    
    <div class="test-section">
        <h2>5. 测试链接</h2>
        <ul>
            <li><a href="/testEncoding">测试控制台输出</a></li>
            <li><a href="/testDirectOutput">测试直接输出</a></li>
            <li><a href="/systemInfo">查看系统编码信息</a></li>
            <li><a href="/testParamEncoding?name=张三&message=这是一条中文消息">测试请求参数编码</a></li>
        </ul>
    </div>
    
    <div class="test-section">
        <h2>6. 测试结果说明</h2>
        <p>如果所有中文内容都能正常显示，说明编码配置正确。</p>
        <p>如果出现乱码，请检查：</p>
        <ul>
            <li>JSP页面的charset设置</li>
            <li>Spring MVC的字符编码过滤器配置</li>
            <li>服务器容器的编码设置</li>
            <li>IDE的编码设置</li>
        </ul>
    </div>
</body>
</html>