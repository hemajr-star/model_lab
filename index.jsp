<%@ page import="java.sql.*" %>
<%
String url = "jdbc:mysql://localhost:3307/test";
String user = "root";
String pass = "password";
String msg="";
Connection con=null;
PreparedStatement ps=null;
Statement st=null;
ResultSet rs=null;
try{
  Class.forName("com.mysql.cj.jdbc.Driver");
  con=DriverManager.getConnection(
  "jdbc:mysql://localhost:3307/test","root","password");

  String t=request.getParameter("title");
  String d=request.getParameter("description");

  if(t!=null && d!=null && !t.isEmpty()){
    ps=con.prepareStatement(
    "insert into items(title,description) values(?,?)");
    ps.setString(1,t);
    ps.setString(2,d);
    ps.executeUpdate();
    msg="Inserted Successfully";
  }

  st=con.createStatement();
  rs=st.executeQuery("select * from items");
}catch(Exception e){
  msg="Error: "+e.getMessage();
}
%>
<html><body>
<h3>Simple JSP + JDBC</h3>
<form method="post">
Title: <input name="title"><br>
Desc: <input name="description"><br>
<input type="submit" value="Save">
</form>
<p><%=msg%></p>

<% while(rs!=null && rs.next()){ %>
<%= rs.getInt("id")+" "+rs.getString("title")+" "+rs.getString("description") %><br>
<% } %>
</body></html>
<%
if(rs!=null) rs.close();
if(st!=null) st.close();
if(ps!=null) ps.close();
if(con!=null) con.close();
%>
