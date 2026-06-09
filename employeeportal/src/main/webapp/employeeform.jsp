<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<html>
<head>
<title>Employee Form</title>
</head>

<body>

	<h2>Employee Registration Form</h2>


	<form:form action="saveEmployee" modelAttribute="emp"
		method="post">

		ID: <form:input path="eid" />
				<br>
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

		<input type="submit" value="Save">

	</form:form>

</body>
</html>