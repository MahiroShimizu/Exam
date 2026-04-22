<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>科目別成績一覧 - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div id="wrapper">
    <%-- サイドバー(共通) --%>
    <%@ include file="/common/sidebar.jsp" %>

    <div id="main">
        <h2>科目別成績一覧</h2>
        <div class="content-box">
            <%-- エラーメッセージ(エラー時のみ表示) --%>
            <c:if test="${not empty errorMessage}">
                <div class="error-message"><c:out value="${errorMessage}" /></div>
            </c:if>

            <c:if test="${not empty subjectName}">
                <p style="margin-bottom:12px;">科目：<strong><c:out value="${subjectName}" /></strong></p>
            </c:if>

            <c:choose>
                <c:when test="${not empty scoreList}">
                    <div class="result-count">${scoreList.size()} 件</div>
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>学生番号</th>
                                <th>氏名</th>
                                <th>クラス</th>
                                <th>得点</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="score" items="${scoreList}">
                                <tr>
                                    <td><c:out value="${score.studentNo}" /></td>
                                    <td><c:out value="${score.studentName}" /></td>
                                    <td><c:out value="${score.classNum}" /></td>
                                    <td><c:out value="${score.score}" /></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="no-data-message">該当する成績情報がありません。</div>
                </c:otherwise>
            </c:choose>

            <br>
            <a href="${pageContext.request.contextPath}/main/TestListServlet" class="link-back">成績参照検索へ戻る</a>
        </div>
    </div>
</div>

<%-- フッター(共通) --%>
<%@ include file="/common/footer.jsp" %>
</body>
</html>
