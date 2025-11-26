package com.msb.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

/**
 * 编码测试控制器
 * 用于验证中文输出是否正常显示
 */
@Controller
public class EncodingTestController {

    /**
     * 测试控制台中文输出
     */
    @RequestMapping("/testEncoding")
    @ResponseBody
    public String testEncoding() {
        // 测试控制台中文输出
        System.out.println("=== 控制台中文输出测试 ===");
        System.out.println("测试中文：你好，世界！");
        System.out.println("测试中英文混合：Hello 世界！");
        System.out.println("测试特殊字符：编码测试 © ® ™");
        
        // 返回JSON响应
        return "{\"status\": \"success\", \"message\": \"编码测试完成，请查看控制台输出\", \"chinese\": \"中文测试：你好，世界！\"}";
    }

    /**
     * 测试JSP页面中文显示
     */
    @RequestMapping("/testJspEncoding")
    public String testJspEncoding(HttpServletRequest request) {
        // 向request中添加中文数据
        request.setAttribute("chineseMessage", "这是从控制器传递的中文消息：你好，世界！");
        request.setAttribute("mixedMessage", "中英文混合：Hello 世界！");
        request.setAttribute("specialChars", "特殊字符测试：编码 © ® ™");
        
        return "/encoding_test.jsp";
    }

    /**
     * 测试直接输出中文到响应
     */
    @RequestMapping("/testDirectOutput")
    public void testDirectOutput(HttpServletResponse response) throws IOException {
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        out.println("<!DOCTYPE html>");
        out.println("<html lang=\"zh-CN\">");
        out.println("<head>");
        out.println("    <meta charset=\"UTF-8\">");
        out.println("    <title>直接输出编码测试</title>");
        out.println("</head>");
        out.println("<body>");
        out.println("    <h1>直接输出编码测试</h1>");
        out.println("    <p>中文测试：你好，世界！</p>");
        out.println("    <p>中英文混合：Hello 世界！</p>");
        out.println("    <p>特殊字符：编码 © ® ™</p>");
        out.println("    <p>当前时间：" + new java.util.Date() + "</p>");
        out.println("</body>");
        out.println("</html>");
    }

    /**
     * 测试请求参数中文处理
     */
    @RequestMapping("/testParamEncoding")
    @ResponseBody
    public String testParamEncoding(String name, String message) {
        System.out.println("=== 请求参数编码测试 ===");
        System.out.println("接收到的name参数：" + name);
        System.out.println("接收到的message参数：" + message);
        
        return "{\"status\": \"success\", \"receivedName\": \"" + name + "\", \"receivedMessage\": \"" + message + "\"}";
    }

    /**
     * 测试系统编码信息
     */
    @RequestMapping("/systemInfo")
    @ResponseBody
    public String getSystemInfo() {
        StringBuilder info = new StringBuilder();
        info.append("=== 系统编码信息 ===\n");
        info.append("file.encoding: ").append(System.getProperty("file.encoding")).append("\n");
        info.append("sun.jnu.encoding: ").append(System.getProperty("sun.jnu.encoding")).append("\n");
        info.append("user.language: ").append(System.getProperty("user.language")).append("\n");
        info.append("user.country: ").append(System.getProperty("user.country")).append("\n");
        info.append("Default Charset: ").append(java.nio.charset.Charset.defaultCharset()).append("\n");
        
        System.out.println(info.toString());
        
        return "{\"status\": \"success\", \"info\": \"" + info.toString().replace("\n", "\\n") + "\"}";
    }
}