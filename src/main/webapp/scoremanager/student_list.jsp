<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>学生管理一覧 - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div id="wrapper">
    <%-- サイドバー(共通) --%>
    <%@ include file="/common/sidebar.jsp" %>

    <div id="main">
        <h2>学生管理一覧</h2>
        <div class="content-box">
            <%-- 絞り込みフォーム --%>
            <form action="${pageContext.request.contextPath}/main/StudentListServlet" method="post">
                <div class="filter-area">
                    <%-- 入学年度ラベル --%>
                    <label>入学年度</label>
                    <%-- 入学年度セレクトボックス --%>
                    <select name="f1">
                        <option value="">-- 選択 --</option>
                        <c:forEach var="year" items="${yearList}">
                            <option value="${year}" <c:if test="${year == param.f1}">selected</c:if>>${year}年度</option>
                        </c:forEach>
                    </select>

                    <%-- クラスラベル --%>
                    <label>クラス</label>
                    <%-- クラスセレクトボックス --%>
                    <select name="f2">
                        <option value="">-- 選択 --</option>
                        <c:forEach var="cls" items="${classList}">
                            <option value="${cls}" <c:if test="${cls == param.f2}">selected</c:if>>${cls}</option>
                        </c:forEach>
                    </select>

                    <%-- 在学中チェックボックス --%>
                    <div class="checkbox-wrap">
                        <input type="checkbox" id="f3" name="f3" value="t"
                               <c:if test="${param.f3 == 't' || empty param.f3}">checked</c:if>>
                        <label for="f3">在学中</label>
                    </div>

                    <%-- 絞り込みボタン --%>
                    <button type="submit" class="btn btn-primary">絞り込み</button>
                </div>
            </form>

            <div class="action-bar">
                <%-- 検索結果件数 --%>
                <div class="result-count">
                    <c:if test="${not empty studentList}">
                        ${studentList.size()} 件
                    </c:if>
                </div>
                <%-- 新規登録リンク --%>
                <a href="${pageContext.request.contextPath}/main/StudentCreateServlet" class="link-btn">＋ 新規登録</a>
            </div>

            <%-- 学生一覧テーブル --%>
            <c:choose>
                <c:when test="${not empty studentList}">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>入学年度</th>
                                <th>学生番号</th>
                                <th>氏名</th>
                                <th>クラス</th>
                                <th>在学中</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="student" items="${studentList}">
                                <tr>
                                    <td><c:out value="${student.entYear}" /></td>
                                    <td><c:out value="${student.no}" /></td>
                                    <td><c:out value="${student.name}" /></td>
                                    <td><c:out value="${student.classNum}" /></td>
                                    <td><c:if test="${student.attending}">○</c:if></td>
                                    <td>
                                        <%-- 学生情報変更リンク --%>
                                        <a href="${pageContext.request.contextPath}/main/StudentUpdateServlet?no=${student.no}" class="link-btn">変更</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <%-- 学生情報なしメッセージ --%>
                    <div class="no-data-message">該当する学生情報がありません。</div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<%-- フッター(共通) --%>
<%@ include file="/common/footer.jsp" %>
</body>
</html>
