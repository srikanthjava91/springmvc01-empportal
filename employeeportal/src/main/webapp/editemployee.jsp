<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>


	<form:form action="update" modelAttribute="employee" method="post">

		<form:hidden path="eid" />

			Name: <form:input path="name" />
		<br>
			Age: <form:input path="age" />
		<br>
			Salary: <form:input path="salary" />
		<br>
			Phone: <form:input path="phone" />
		<br>
			City: <form:input path="city" />
		<br>

		<input type="submit" value="Update">

	</form:form>

</body>
</html>