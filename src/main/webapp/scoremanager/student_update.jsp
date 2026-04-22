<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>学生変更 - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div id="wrapper">
    <%-- サイドバー(共通) --%>
    <%@ include file="/common/sidebar.jsp" %>

    <div id="main">
        <h2>学生変更</h2>
        <div class="content-box">
            <%-- エラーメッセージ(エラー時のみ表示) --%>
            <c:if test="${not empty errors}">
                <c:forEach var="error" items="${errors}">
                    <div class="error-message"><c:out value="${error}" /></div>
                </c:forEach>
            </c:if>

            <form action="${pageContext.request.contextPath}/main/StudentUpdateServlet" method="post">
                <%-- 学生番号(hidden) --%>
                <input type="hidden" name="no" value="${student.no}">
                <table class="form-table">
                    <tr>
                        <th>入学年度</th>
                        <td>
                            <select name="ent_year">
                                <c:forEach var="year" items="${yearList}">
                                    <option value="${year}" <c:if test="${year == student.entYear}">selected</c:if>>${year}年度</option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <th>学生番号</th>
                        <td>
                            <input type="text" name="no_disp" value="${student.no}" readonly>
                        </td>
                    </tr>
                    <tr>
                        <th><label for="name">氏名</label></th>
                        <td>
                            <input type="text"
                                   id="name"
                                   name="name"
                                   maxlength="30"
                                   value="${student.name}">
                        </td>
                    </tr>
                    <tr>
                        <th>クラス</th>
                        <td>
                            <select name="class_num">
                                <c:forEach var="cls" items="${classList}">
                                    <option value="${cls}" <c:if test="${cls == student.classNum}">selected</c:if>>${cls}</option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                </table>
                <br>
                <%-- 変更ボタン --%>
                <button type="submit" class="btn btn-primary">変更</button>
                &nbsp;
                <%-- 戻るリンク --%>
                <a href="${pageContext.request.contextPath}/main/StudentListServlet" class="link-back">学生管理一覧へ戻る</a>
            </form>
        </div>
    </div>
</div>

<%-- フッター(共通) --%>
<%@ include file="/common/footer.jsp" %>
</body>
</html>
