<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>科目登録 - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div id="wrapper">
    <%-- サイドバー(共通) --%>
    <%@ include file="/common/sidebar.jsp" %>

    <div id="main">
        <h2>科目登録</h2>
        <div class="content-box">
            <%-- エラーメッセージ(エラー時のみ表示) --%>
            <c:if test="${not empty errors}">
                <c:forEach var="error" items="${errors}">
                    <div class="error-message"><c:out value="${error}" /></div>
                </c:forEach>
            </c:if>

            <form action="${pageContext.request.contextPath}/main/SubjectCreateServlet" method="post">
                <table class="form-table">
                    <tr>
                        <%-- 科目コードラベル --%>
                        <th><label for="cd">科目コード</label></th>
                        <td>
                            <%-- 科目コード入力テキスト --%>
                            <input type="text"
                                   id="cd"
                                   name="cd"
                                   maxlength="3"
                                   placeholder="科目コードを入力してください"
                                   value="${cd}">
                        </td>
                    </tr>
                    <tr>
                        <%-- 科目名ラベル --%>
                        <th><label for="name">科目名</label></th>
                        <td>
                            <%-- 科目名入力テキスト --%>
                            <input type="text"
                                   id="name"
                                   name="name"
                                   maxlength="20"
                                   placeholder="科目名を入力してください"
                                   value="${name}">
                        </td>
                    </tr>
                </table>
                <br>
                <%-- 登録ボタン --%>
                <input type="submit" value="登録" class="btn btn-primary">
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
