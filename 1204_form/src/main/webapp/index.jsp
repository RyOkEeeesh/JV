<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>フォーム</title>
</head>
<body>
    <h1>入力フォーム</h1>

    <%-- action: 送信先 / method: post（get にするとURLに値が付く） --%>
    <form action="Form" method="post">

        <%-- テキスト --%>
        <p>名前: <input type="text" name="name" required></p>

        <%-- 数値 --%>
        <p>年齢: <input type="number" name="age" min="0" max="150"></p>

        <%-- メール --%>
        <p>メール: <input type="email" name="email"></p>

        <%-- パスワード --%>
        <p>パスワード: <input type="password" name="password"></p>

        <%-- ラジオボタン（同じ name で1つだけ選択） --%>
        <p>性別:
            <label><input type="radio" name="gender" value="男性" checked>男性</label>
            <label><input type="radio" name="gender" value="女性">女性</label>
            <label><input type="radio" name="gender" value="その他">その他</label>
        </p>

        <%-- チェックボックス（同じ name で複数選択 → getParameterValues で受け取る） --%>
        <p>趣味:
            <label><input type="checkbox" name="hobby" value="読書">読書</label>
            <label><input type="checkbox" name="hobby" value="音楽">音楽</label>
            <label><input type="checkbox" name="hobby" value="スポーツ">スポーツ</label>
        </p>

        <%-- セレクトボックス --%>
        <p>都道府県:
            <select name="pref">
                <option value="">選択してください</option>
                <option value="東京">東京</option>
                <option value="大阪">大阪</option>
                <option value="愛知">愛知</option>
            </select>
        </p>

        <%-- テキストエリア --%>
        <p>備考:<br>
            <textarea name="memo" rows="4" cols="40"></textarea>
        </p>

        <%-- 非表示項目 --%>
        <input type="hidden" name="from" value="index.jsp">

        <button type="submit">送信</button>
        <button type="reset">リセット</button>
    </form>
</body>
</html>
