# Simple JSP + JDBC

This is a very basic Tomcat project.

## Project Files

- `index.jsp` : JSP page for insert and display
- `WEB-INF/web.xml` : basic Tomcat config
- `WEB-INF/lib/README.txt` : where JDBC jar can go
- `sql/items.sql` : database and table script

## Run Steps
1. Copy this project folder into `apache-tomcat/webapps/simple`
2. Put `mysql-connector-j.jar` in `apache-tomcat/lib` or `WEB-INF/lib`
3. Run the SQL file in MySQL
4. Start Tomcat
5. Open `http://localhost:8080/simple/index.jsp`
