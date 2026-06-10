<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>



	<table border="1">

		<tr>
			<th>ID</th>
			<th>Name</th>
			<th>Age</th>
			<th>Salary</th>
			<th>Phone</th>
			<th>City</th>
			<th>Edit</th>
			<th>Delete</th>
		</tr>

		<c:forEach var="es" items="${empList}">

			<tr>
				<td>${es.eid}</td>
				<td>${es.name}</td>
				<td>${es.age}</td>
				<td>${es.salary}</td>
				<td>${es.phone}</td>
				<td>${es.city}</td>

				<td><a href="edit/${es.eid}">Edit</a></td>
				<td><a href="delete/${es.eid}">Delete</a></td>

			</tr>

		</c:forEach>

	</table>

</body>
</html>