<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>科目管理一覧 - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div id="wrapper">
    <%-- サイドバー(共通) --%>
    <%@ include file="/common/sidebar.jsp" %>

    <div id="main">
        <h2>科目管理一覧</h2>
        <div class="content-box">
            <div class="action-bar">
                <div></div>
                <%-- 新規登録リンク --%>
                <a href="${pageContext.request.contextPath}/main/SubjectCreateServlet" class="link-btn">＋ 新規登録</a>
            </div>

            <%-- 科目一覧テーブル --%>
            <c:choose>
                <c:when test="${not empty subjectList}">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <%-- ヘッダ(科目コード) --%>
                                <th>科目コード</th>
                                <%-- ヘッダ(科目名) --%>
                                <th>科目名</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="subject" items="${subjectList}">
                                <tr>
                                    <%-- 科目情報(科目コード) --%>
                                    <td><c:out value="${subject.cd}" /></td>
                                    <%-- 科目情報(科目名) --%>
                                    <td><c:out value="${subject.name}" /></td>
                                    <td>
                                        <%-- 科目情報変更リンク --%>
                                        <a href="${pageContext.request.contextPath}/main/SubjectUpdateServlet?cd=${subject.cd}" class="link-btn">変更</a>
                                        <%-- 科目情報削除リンク --%>
                                        <a href="${pageContext.request.contextPath}/main/SubjectDeleteServlet?cd=${subject.cd}" class="link-btn" style="color:#c0392b;">削除</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <%-- 科目が登録されていない場合 --%>
                    <div class="no-data-message">登録されている科目がありません。</div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<%-- フッター(共通) --%>
<%@ include file="/common/footer.jsp" %>
</body>
</html>
