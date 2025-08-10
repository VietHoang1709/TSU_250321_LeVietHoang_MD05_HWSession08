<%--
  Created by IntelliJ IDEA.
  User: leviethoang
  Date: 2025/08/10
  Time: 17:20
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Danh sách sinh viên</title>
</head>
<body>
<h2>Danh sách sinh viên</h2>
<p><a href="/students/add">Thêm sinh viên mới</a></p>
<table border="1" cellpadding="5" cellspacing="0">
  <thead>
  <tr>
    <th>ID</th>
    <th>Tên</th>
    <th>Email</th>
    <th>Ngày sinh</th>
    <th>Hành động</th>
  </tr>
  </thead>
  <tbody>
  <c:forEach var="student" items="${students}">
    <tr>
      <td>${student.id}</td>
      <td>${student.name}</td>
      <td>${student.email}</td>
      <td>${student.dob}</td>
      <td>
        <a href="edit/${student.id}">Sửa</a> |
        <a href="delete/${student.id}">Xóa</a>
      </td>
    </tr>
  </c:forEach>
  </tbody>
</table>
</body>
</html>

