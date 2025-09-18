<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.Connection" %>
    <%@page import="java.sql.DriverManager" %>
    <%@page import="java.sql.Statement" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%

String firstname = request.getParameter("firstname");
out.print("First Name: "+firstname);
String lastname = request.getParameter("lastname");
out.print("<br>Last Name: "+ lastname);
Class.forName("com.mysql.jdbc.Driver");//LOCATE THE JAVA DATABASE CONNECTIVITY(BRIDGE)
out.print("<br>Connect to JDBC successfully");
String URL = "jdbc:mysql://localhost:3306/isit352_1?user=root&password=";
Connection conn = DriverManager.getConnection(URL);//LOGGING IN TO MYSQL DATABASE
out.print("<br>Log in to MySQL Database successfully.");
String InsertCommand = String.format("insert into customer values ('%s','%s')",firstname,lastname);
Statement stmt = conn.createStatement();
stmt.execute(InsertCommand);
%>

</body>
</html>