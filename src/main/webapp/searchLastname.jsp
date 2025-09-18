<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.Connection" %>
    <%@page import="java.sql.DriverManager" %>
    <%@page import="java.sql.Statement" %>
    <%@page import="java.sql.ResultSet" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%

String lastname = request.getParameter("lastname");
out.print("<br>Search for Last Name: "+ lastname);
Class.forName("com.mysql.jdbc.Driver");//LOCATE THE JAVA DATABASE CONNECTIVITY(BRIDGE)
out.print("<br>Connect to JDBC successfully");
String URL = "jdbc:mysql://localhost/isit352_1?user=root&password=";
Connection conn = DriverManager.getConnection(URL);//LOGGING IN TO MYSQL DATABASE
out.print("<br>Log in to mysql Database successfully");
String SelectCommand = String.format("select * from customer where lastname = '%s'",lastname);
//out.print(SelectCommand);
Statement stmt = conn.createStatement();
ResultSet result = stmt.executeQuery(SelectCommand);//store result from the database temporarily until page is closed
int row = result.getRow();
out.print("<br>Below is the result of yoru search:");
out.print("<br>Number of Record(s) found: "+row);

while(result.next()){
	String fn = result.getString(1);
	String ln = result.getString(2);
	out.print("<br>"+fn+" "+ln);
}




%>

</body>
</html>