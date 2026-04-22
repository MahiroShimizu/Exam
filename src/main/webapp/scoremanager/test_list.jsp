<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>成績参照検索 - 得点管理システム</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%-- ヘッダー(共通) --%>
<%@ include file="/common/header.jsp" %>

<div id="wrapper">
    <%-- サイドバー(共通) --%>
    <%@ include file="/common/sidebar.jsp" %>

    <div id="main">
        <h2>成績参照検索</h2>
        <div class="content-box">
            <%-- エラーメッセージ(エラー時のみ表示) --%>
            <c:if test="${not empty errorMessage}">
                <div class="error-message"><c:out value="${errorMessage}" /></div>
            </c:if>

            <form action="${pageContext.request.contextPath}/main/TestListServlet" method="post">
                <table class="form-table">
                    <tr>
                        <th>検索方法</th>
                        <td>
                            <label>
                                <input type="radio" name="searchType" value="subject"
                                    <c:if test="${searchType == 'subject' || empty searchType}">checked</c:if>>
                                科目別
                            </label>
                            &nbsp;&nbsp;
                            <label>
                                <input type="radio" name="searchType" value="student"
                                    <c:if test="${searchType == 'student'}">checked</c:if>>
                                学生別
                            </label>
                        </td>
                    </tr>
                    <tr id="row_subject">
                        <th><label for="subject_cd">科目</label></th>
                        <td>
                            <%-- 科目セレクトボックス --%>
                            <select id="subject_cd" name="subject_cd">
                                <option value="">-- 選択してください --</option>
                                <c:forEach var="subject" items="${subjectList}">
                                    <option value="${subject.cd}"
                                        <c:if test="${subject.cd == param.subject_cd}">selected</c:if>>
                                        <c:out value="${subject.name}" />
                                    </option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                    <tr id="row_student">
                        <th><label for="student_no">学生番号</label></th>
                        <td>
                            <%-- 学生番号セレクトボックス --%>
                            <select id="student_no" name="student_no">
                                <option value="">-- 選択してください --</option>
                                <c:forEach var="student" items="${studentList}">
                                    <option value="${student.no}"
                                        <c:if test="${student.no == param.student_no}">selected</c:if>>
                                        <c:out value="${student.no}" /> - <c:out value="${student.name}" />
                                    </option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                </table>
                <br>
                <%-- 検索ボタン(科目別) --%>
                <button type="submit" name="searchSubject" class="btn btn-primary" id="btn_subject">科目別で検索</button>
                &nbsp;
                <%-- 検索ボタン(学生別) --%>
                <button type="submit" name="searchStudent" class="btn btn-primary" id="btn_student">学生別で検索</button>
            </form>
        </div>
    </div>
</div>

<%-- フッター(共通) --%>
<%@ include file="/common/footer.jsp" %>

<script>
    /* 検索タイプに応じて表示切り替え */
    function toggleSearchType() {
        var type = document.querySelector('input[name="searchType"]:checked').value;
        document.getElementById('row_subject').style.display  = (type === 'subject') ? '' : 'none';
        document.getElementById('row_student').style.display  = (type === 'student') ? '' : 'none';
        document.getElementById('btn_subject').style.display  = (type === 'subject') ? '' : 'none';
        document.getElementById('btn_student').style.display  = (type === 'student') ? '' : 'none';
    }
    document.querySelectorAll('input[name="searchType"]').forEach(function(el) {
        el.addEventListener('change', toggleSearchType);
    });
    toggleSearchType();
</script>
</body>
</html>
