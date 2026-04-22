<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>学生登録 - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div id="wrapper">
    <%-- サイドバー(共通) --%>
    <%@ include file="/common/sidebar.jsp" %>

    <div id="main">
        <h2>学生登録</h2>
        <div class="content-box">
            <%-- エラーメッセージ(エラー時のみ表示) --%>
            <c:if test="${not empty errors}">
                <c:forEach var="error" items="${errors}">
                    <div class="error-message"><c:out value="${error}" /></div>
                </c:forEach>
            </c:if>

            <form action="${pageContext.request.contextPath}/main/StudentCreateServlet" method="post">
                <table class="form-table">
                    <tr>
                        <%-- 入学年度ラベル --%>
                        <th><label for="ent_year">入学年度</label></th>
                        <td>
                            <%-- 入学年度セレクトボックス --%>
                            <select id="ent_year" name="ent_year">
                                <option value="">-- 選択してください --</option>
                                <c:forEach var="year" items="${yearList}">
                                    <option value="${year}" <c:if test="${year == param.ent_year}">selected</c:if>>${year}年度</option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <%-- 学生番号ラベル --%>
                        <th><label for="no">学生番号</label></th>
                        <td>
                            <%-- 学生番号入力テキスト --%>
                            <input type="text"
                                   id="no"
                                   name="no"
                                   maxlength="10"
                                   placeholder="学生番号を入力してください"
                                   value="${no}">
                        </td>
                    </tr>
                    <tr>
                        <%-- 氏名ラベル --%>
                        <th><label for="name">氏名</label></th>
                        <td>
                            <%-- 氏名入力テキスト --%>
                            <input type="text"
                                   id="name"
                                   name="name"
                                   maxlength="30"
                                   placeholder="氏名を入力してください"
                                   value="${name}">
                        </td>
                    </tr>
                    <tr>
                        <%-- クラスラベル --%>
                        <th><label for="class_num">クラス</label></th>
                        <td>
                            <%-- クラスセレクトボックス --%>
                            <select id="class_num" name="class_num">
                                <option value="">-- 選択してください --</option>
                                <c:forEach var="cls" items="${classList}">
                                    <option value="${cls}" <c:if test="${cls == param.class_num}">selected</c:if>>${cls}</option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                </table>
                <br>
                <%-- 登録して終了ボタン --%>
                <button type="submit" name="end" class="btn btn-primary">登録して終了</button>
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
