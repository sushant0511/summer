<%@page import="om.jva.db.DbConnect"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
String name=request.getParameter("name");
String email=request.getParameter("email");
String pass=request.getParameter("pwd");
String cpwd=request.getParameter("cpwd");
if(pass.equals(cpwd))
{
	
	Connection connection=DbConnect.getConnection();
	out.println(connection);
	Statement statement=connection.createStatement();
	String query="insert into user(`name`,`email`,`password`) values('"+name+"','"+email+"','"+pass+"')";
	statement.executeUpdate(query);
	System.out.println("Data Insrted successfully");
	response.sendRedirect("index.html");
	
	
	
	
	
	
	
	
	
	
	
}
else
{
	response.sendRedirect("index.html");
}









%>

</body>
</html>