<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>メインメニュー - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div id="wrapper">
    <%-- サイドバー(共通) --%>
    <%@ include file="/common/sidebar.jsp" %>

    <div id="main">
        <h2>メインメニュー</h2>
        <div class="menu-cards">
            <%-- 学生管理リンク --%>
            <a href="${pageContext.request.contextPath}/main/StudentListServlet" class="menu-card">
                <div class="menu-card-title">学生管理</div>
            </a>

            <%-- 成績管理グループ --%>
            <div class="menu-card-group">
                <h3>成績管理</h3>
                <div class="sub-links">
                    <%-- 成績登録リンク --%>
                    <a href="${pageContext.request.contextPath}/main/TestRegistServlet">成績登録</a>
                    <%-- 成績参照リンク --%>
                    <a href="${pageContext.request.contextPath}/main/TestListServlet">成績参照</a>
                </div>
            </div>

            <%-- 科目管理リンク --%>
            <a href="${pageContext.request.contextPath}/main/SubjectListServlet" class="menu-card">
                <div class="menu-card-title">科目管理</div>
            </a>
        </div>
    </div>
</div>

<%-- フッター(共通) --%>
<%@ include file="/common/footer.jsp" %>
</body>
</html>
