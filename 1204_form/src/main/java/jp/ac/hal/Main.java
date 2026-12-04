package jp.ac.hal;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/Sample")
public class Main extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8"); // 日本語の文字化け防止（getParameter より前に呼ぶ）

        String name = req.getParameter("name"); // <input name="name"> の値
        String age = req.getParameter("age");   // <input name="age"> の値（文字列で届く）

        req.setAttribute("name", name);
        req.setAttribute("age", age);
        req.getRequestDispatcher("/WEB-INF/jsp/hello.jsp").forward(req, res);
    }
}
