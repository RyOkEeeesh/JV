<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>Hello</title>
</head>
<body>
    <h1>hello world</h1>
    <p>名前: <%= request.getAttribute("name") %></p>
    <p>年齢: <%= request.getAttribute("age") %></p>
    <p><a href="./">戻る</a></p>
</body>
</html>
