<%@page import="om.jva.db.DbConnect"%>
<%@page import="java.sql.*"%>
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

String name=request.getParameter("email");
String pass=request.getParameter("pwd");

out.println(name);
out.println(pass);
try
{

Connection connection=DbConnect.getConnection();
out.println(connection);
Statement statement=connection.createStatement();
ResultSet set=statement.executeQuery("select * from user");
String x=name;
int flag=99;
while(set.next())
{
	if(name.equals(set.getString(3)) && pass.equals(set.getString(4)))
	{
				
		flag=100;
		break;
	}
	
}

out.println(x);
if(flag==100)
{
	response.sendRedirect("welcome.jsp");
}
else
{
	response.sendRedirect("index.html");
}






	
	
	
}
catch(Exception e)
{
	System.out.println(e);
}


















%>


</body>
</html>