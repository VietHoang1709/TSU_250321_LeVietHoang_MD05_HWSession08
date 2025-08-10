<%--
  Created by IntelliJ IDEA.
  User: leviethoang
  Date: 2025/08/10
  Time: 17:33
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<html>
<head>
  <title>Thêm sinh viên</title>
</head>
<body>
<h2>Thêm sinh viên mới</h2>

<form:form method="POST" modelAttribute="student" action="/students/add">
  <p>
    <label>Tên:</label>
    <form:input path="name" />
  </p>
  <p>
    <label>Email:</label>
    <form:input path="email" />
  </p>
  <p>
    <label>Ngày sinh (yyyy-MM-dd):</label>
    <form:input path="dob" />
  </p>
  <p>
    <button type="submit">Thêm</button>
  </p>
</form:form>

<p><a href="/students">Quay lại danh sách</a></p>
</body>
</html>

