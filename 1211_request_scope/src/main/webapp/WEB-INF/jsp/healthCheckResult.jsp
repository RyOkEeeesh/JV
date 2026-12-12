<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="jp.ac.hal.model.Health" %>
<%
    Health health = (Health) request.getAttribute("health");
%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>BMI診断結果</title>
</head>
<body>
    <h1>BMI診断結果</h1>
    <% if (health != null) { %>
        <p>身長: <%= health.getHeight() %> cm</p>
        <p>体重: <%= health.getWeight() %> kg</p>
        <p>BMI: <%= String.format("%.1f", health.getBmi()) %></p>
        <p>体型: <%= health.getBodyType() %></p>
    <% } else { %>
        <p>診断データが見つかりませんでした。</p>
    <% } %>
    <p><a href="./">戻る</a></p>
</body>
</html>
