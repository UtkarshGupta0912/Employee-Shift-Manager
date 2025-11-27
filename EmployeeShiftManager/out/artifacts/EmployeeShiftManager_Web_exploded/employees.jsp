<%@ page import="java.sql.*" %>
<%@ include file="includes/header.jsp" %>
<%@ include file="db.jsp" %>

<%
    String message = null;
    String messageType = "success";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String name = request.getParameter("name");
        String department = request.getParameter("department");
        String role = request.getParameter("role");

        if (name != null && name.trim().length() > 0) {
            try {
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO employees (name, department, role) VALUES (?, ?, ?)"
                );
                ps.setString(1, name);
                ps.setString(2, department);
                ps.setString(3, role);
                ps.executeUpdate();
                ps.close();
                message = "Employee added successfully!";
            } catch (Exception e) {
                e.printStackTrace();
                message = "Error adding employee: " + e.getMessage();
                messageType = "error";
            }
        } else {
            message = "Name is required.";
            messageType = "error";
        }
    }
%>

<section class="page-header">
    <h1>Employees</h1>
    <p>Manage employee records.</p>
</section>

<% if (message != null) { %>
<div class="alert <%= "error".equals(messageType) ? "alert-danger" : "alert-success" %>">
    <%= message %>
</div>
<% } %>

<div class="grid-2">
    <div class="card">
        <h2>Add Employee</h2>
        <form method="post" class="form-grid">
            <label>
                Name
                <input type="text" name="name" required>
            </label>
            <label>
                Department
                <input type="text" name="department" placeholder="e.g. IT, HR">
            </label>
            <label>
                Role
                <input type="text" name="role" placeholder="e.g. Developer, Manager">
            </label>
            <button type="submit" class="btn-primary">Save Employee</button>
        </form>
    </div>

    <div class="card">
        <h2>All Employees</h2>
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Department</th>
                        <th>Role</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    try {
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM employees ORDER BY id DESC");
                        ResultSet rs = ps.executeQuery();
                        while (rs.next()) {
                %>
                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("department") %></td>
                        <td><%= rs.getString("role") %></td>
                    </tr>
                <%
                        }
                        rs.close();
                        ps.close();
                        con.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
