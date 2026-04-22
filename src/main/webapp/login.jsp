<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ログイン - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div class="login-wrapper">
    <div class="login-box">
        <h2>ログイン</h2>

        <%-- ログインエラーメッセージ(エラー時のみ表示) --%>
        <c:if test="${not empty errorMessage}">
            <div class="error-message">
                <c:out value="${errorMessage}" />
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
            <%-- ログインID --%>
            <div class="form-group">
                <label for="id">ログインID</label>
                <input type="text"
                       id="id"
                       name="id"
                       maxlength="10"
                       placeholder="半角でご入力ください"
                       value="${id}"
                       autocomplete="username">
            </div>

            <%-- パスワード --%>
            <div class="form-group">
                <label for="password">パスワード</label>
                <input type="password"
                       id="password"
                       name="password"
                       maxlength="30"
                       placeholder="30文字以内の半角英数字でご入力ください"
                       autocomplete="current-password">
                <div class="show-password">
                    <input type="checkbox" id="chk_d_ps" name="chk_d_ps">
                    <label for="chk_d_ps">パスワードを表示</label>
                </div>
            </div>

            <%-- ログインボタン --%>
            <input type="submit" name="login" value="ログイン" class="btn btn-primary btn-block">
        </form>
    </div>
</div>

<%-- フッター(共通) --%>
<%@ include file="/common/footer.jsp" %>

<script>
    /* パスワード表示/非表示 */
    document.getElementById('chk_d_ps').addEventListener('change', function() {
        var pwField = document.getElementById('password');
        pwField.type = this.checked ? 'text' : 'password';
    });
</script>
</body>
</html>
