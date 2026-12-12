<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>BMI診断</title>
</head>
<body>
    <h1>BMI診断</h1>
    <form action="Sample" method="post">
        <p>身長(cm): <input type="number" name="height" step="0.1" min="1" required></p>
        <p>体重(kg): <input type="number" name="weight" step="0.1" min="1" required></p>
        <button type="submit">診断する</button>
    </form>
</body>
</html>
