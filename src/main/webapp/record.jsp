<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="om.jva.db.DbConnect"%>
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


try
{

Connection connection=DbConnect.getConnection();

Statement statement=connection.createStatement();
ResultSet set=statement.executeQuery("select * from user");

while(set.next())
{

out.println(set.getInt(1)+" "+set.getString(2)+" "+set.getString(3));
	
}
}
catch(Exception e)
{
	System.out.println(e);
}

%>





</body>
</html>