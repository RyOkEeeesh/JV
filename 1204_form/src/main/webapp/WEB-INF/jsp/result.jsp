<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%!
    // HTML エスケープ（XSS 対策）。null は空文字にする
    private String h(Object o) {
        if (o == null) return "";
        return o.toString()
                .replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>結果</title>
</head>
<body>
    <h1>送信結果</h1>
    <%-- Servlet で setAttribute した値を getAttribute で取り出す --%>
    <p>名前: <%= h(request.getAttribute("name")) %></p>
    <p>年齢: <%= h(request.getAttribute("age")) %></p>
    <p>メール: <%= h(request.getAttribute("email")) %></p>
    <p>パスワード: <%= h(request.getAttribute("password")) %></p>
    <p>性別: <%= h(request.getAttribute("gender")) %></p>
    <p>趣味: <%= h(request.getAttribute("hobby")) %></p>
    <p>都道府県: <%= h(request.getAttribute("pref")) %></p>
    <p>備考: <%= h(request.getAttribute("memo")).replace("\n", "<br>") %></p>
    <p>送信元: <%= h(request.getAttribute("from")) %></p>
    <p><a href="./">戻る</a></p>
</body>
</html>
