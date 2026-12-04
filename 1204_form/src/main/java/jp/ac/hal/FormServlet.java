package jp.ac.hal;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/Form")
public class FormServlet extends HttpServlet {

    // GET（URL直打ちなど）は入力画面へ戻す
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        res.sendRedirect("./");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8"); // 日本語の文字化け防止（getParameter より前に呼ぶ）

        // フォームの値を受け取る（name 属性と同じ名前で指定）
        String name     = req.getParameter("name");
        String age      = req.getParameter("age");            // 数値も文字列で届く
        String email    = req.getParameter("email");
        String password = req.getParameter("password");
        String gender   = req.getParameter("gender");
        String[] hobby  = req.getParameterValues("hobby");    // チェックボックスは配列。未選択なら null
        String pref     = req.getParameter("pref");
        String memo     = req.getParameter("memo");
        String from     = req.getParameter("from");

        // 表示用に加工
        String hobbyText = (hobby == null) ? "なし" : String.join("、", hobby);
        String passwordText = (password == null || password.isEmpty()) ? "未入力" : "********";

        // JSP に渡す
        req.setAttribute("name", name);
        req.setAttribute("age", age);
        req.setAttribute("email", email);
        req.setAttribute("password", passwordText);
        req.setAttribute("gender", gender);
        req.setAttribute("hobby", hobbyText);
        req.setAttribute("pref", pref);
        req.setAttribute("memo", memo);
        req.setAttribute("from", from);

        req.getRequestDispatcher("/WEB-INF/jsp/result.jsp").forward(req, res);
    }
}
