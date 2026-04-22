<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- ヘッダー共通パーツ --%>
<div id="header">
    <h1>得点管理システム</h1>
    <div class="header-right">
        <%-- ログイン後のみ表示 --%>
        <c:if test="${not empty loginUser}">
            <span class="login-user"><c:out value="${loginUser}" />様</span>
            <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-link">ログアウト</a>
        </c:if>
    </div>
</div>
