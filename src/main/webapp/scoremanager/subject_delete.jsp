<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>科目削除 - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div id="wrapper">
    <%-- サイドバー(共通) --%>
    <%@ include file="/common/sidebar.jsp" %>

    <div id="main">
        <h2>科目削除</h2>
        <div class="content-box">
            <%-- 確認メッセージ(「」の中は選択された科目情報の科目名と科目コードを表示) --%>
            <p>「<c:out value="${subject.name}" />（<c:out value="${subject.cd}" />）」を削除してもよろしいですか？</p>
            <br>

            <form action="${pageContext.request.contextPath}/main/SubjectDeleteServlet" method="post">
                <%-- 科目コード(hidden) --%>
                <input type="hidden" name="subject_cd" value="${subject.cd}">
                <%-- 科目名(hidden) --%>
                <input type="hidden" name="subject_name" value="${subject.name}">

                <%-- 削除ボタン --%>
                <input type="submit" value="削除" class="btn btn-danger">
                &nbsp;
                <%-- 戻るリンク --%>
                <a href="${pageContext.request.contextPath}/main/SubjectListServlet" class="link-back">科目管理一覧へ戻る</a>
            </form>
        </div>
    </div>
</div>

<%-- フッター(共通) --%>
<%@ include file="/common/footer.jsp" %>
</body>
</html>
