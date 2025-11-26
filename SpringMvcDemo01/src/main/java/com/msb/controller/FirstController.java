package com.msb.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller// 放入到Spring MVC容器中
public class FirstController {
    /*
     * 请求转发的简单写法（平时使用的方式）
     * 返回值是String，表示跳转的资源路径
     */
    @RequestMapping("/test2")
    public String test2(){
        System.out.println("test2方法执行了");
        return "/first.jsp";//    请求转发到first.jsp中    / ： 根路径
    }
}
