<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>科目登録完了 - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div id="wrapper">
    <%-- サイドバー(共通) --%>
    <%@ include file="/common/sidebar.jsp" %>

    <div id="main">
        <h2>科目登録完了</h2>
        <div class="content-box">
            <%-- 完了メッセージ --%>
            <div class="success-message">科目情報を登録しました。</div>
            <br>
            <%-- 戻るリンク(科目登録画面) --%>
            <a href="${pageContext.request.contextPath}/main/SubjectCreateServlet" class="link-btn">続けて登録する</a>
            &nbsp;&nbsp;
            <%-- 科目一覧リンク --%>
            <a href="${pageContext.request.contextPath}/main/SubjectListServlet" class="link-back">科目管理一覧へ戻る</a>
        </div>
    </div>
</div>

<%-- フッター(共通) --%>
<%@ include file="/common/footer.jsp" %>
</body>
</html>
