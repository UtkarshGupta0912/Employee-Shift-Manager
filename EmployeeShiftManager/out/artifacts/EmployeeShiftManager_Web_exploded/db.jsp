<%@ page import="java.sql.*" %>
<%
    String jdbcUrl  = "jdbc:mysql://localhost:3306/shift_management?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    String jdbcUser = "root";          // TODO: change if needed
    String jdbcPass = "Amrendra@123";      // TODO: change to your MySQL password

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(jdbcUrl, jdbcUser, jdbcPass);
%>
