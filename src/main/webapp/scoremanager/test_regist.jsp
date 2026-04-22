<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>成績管理一覧 - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div id="wrapper">
    <%-- サイドバー(共通) --%>
    <%@ include file="/common/sidebar.jsp" %>

    <div id="main">
        <h2>成績管理一覧</h2>
        <div class="content-box">
            <%-- エラーメッセージ(エラー時のみ表示) --%>
            <c:if test="${not empty errorMessage}">
                <div class="error-message"><c:out value="${errorMessage}" /></div>
            </c:if>

            <form action="${pageContext.request.contextPath}/main/TestRegistServlet" method="post">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>入学年度</th>
                            <th>学生番号</th>
                            <th>氏名</th>
                            <th>クラス</th>
                            <th>在学中</th>
                            <th>得点</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="student" items="${studentList}" varStatus="status">
                            <tr>
                                <td><c:out value="${student.entYear}" /></td>
                                <td><c:out value="${student.no}" /></td>
                                <td><c:out value="${student.name}" /></td>
                                <td><c:out value="${student.classNum}" /></td>
                                <td><c:if test="${student.attending}">○</c:if></td>
                                <td>
                                    <input type="hidden" name="studentNo_${status.index}" value="${student.no}">
                                    <input type="text" name="score_${status.index}" class="score-input"
                                           value="${student.score}" maxlength="3">
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                <br>
                <%-- 登録ボタン --%>
                <button type="submit" class="btn btn-primary">登録</button>
            </form>
        </div>
    </div>
</div>

<%-- フッター(共通) --%>
<%@ include file="/common/footer.jsp" %>
</body>
</html>
