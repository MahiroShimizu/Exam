<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- サイドバー共通パーツ --%>
<div id="sidebar">
    <%-- ログイン後のみナビゲーション表示。未ログイン時は空表示 --%>
    <c:if test="${not empty loginUser}">
        <nav>
            <ul>
                <li><a href="${pageContext.request.contextPath}/main/MenuServlet">メニュー</a></li>
                <li><a href="${pageContext.request.contextPath}/main/StudentListServlet">学生管理</a></li>
                <li class="nav-group-label">成績管理</li>
                <li class="nav-sub"><a href="${pageContext.request.contextPath}/main/TestRegistServlet">成績登録</a></li>
                <li class="nav-sub"><a href="${pageContext.request.contextPath}/main/TestListServlet">成績参照</a></li>
                <li><a href="${pageContext.request.contextPath}/main/SubjectListServlet">科目管理</a></li>
            </ul>
        </nav>
    </c:if>
</div>
