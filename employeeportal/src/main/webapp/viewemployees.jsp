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

		<c:forEach var="e" items="${list}">

			<tr>
				<td>${e.eid}</td>
				<td>${e.name}</td>
				<td>${e.age}</td>
				<td>${e.salary}</td>
				<td>${e.phone}</td>
				<td>${e.city}</td>

				<td><a href="edit/${e.eid}">Edit</a></td>
				<td><a href="delete/${e.eid}">Delete</a></td>

			</tr>

		</c:forEach>

	</table>

</body>
</html>