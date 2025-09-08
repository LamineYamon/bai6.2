<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Survey Results</title>
    <link rel="stylesheet" href="styles/main.css">
</head>
<body>
    <h1>Thanks for taking our survey!</h1>
    <p>Here is the information that you entered:</p>
    <p>Email: ${user.email}</p>
    <p>First Name: ${user.firstName}</p>
    <p>Last Name: ${user.lastName}</p>
    <p>Heard From: ${user.heardFrom}</p>
    <p>Updates: ${user.wantsUpdates}</p>

    <c:if test="${user.wantsUpdates eq 'Yes'}">
        <p>Contact Via: ${user.contactVia}</p>
    </c:if>
</body>
</html>
