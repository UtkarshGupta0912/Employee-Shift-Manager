<%@ page import="java.sql.*" %>
<%@ include file="includes/header.jsp" %>
<%@ include file="db.jsp" %>

<%
    String message = null;
    String messageType = "success";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String shiftName = request.getParameter("shift_name");
        String startTime = request.getParameter("start_time");
        String endTime = request.getParameter("end_time");

        if (shiftName != null && shiftName.trim().length() > 0) {
            try {
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO shifts (shift_name, start_time, end_time) VALUES (?, ?, ?)"
                );
                ps.setString(1, shiftName);
                ps.setString(2, startTime);
                ps.setString(3, endTime);
                ps.executeUpdate();
                ps.close();
                message = "Shift added successfully!";
            } catch (Exception e) {
                e.printStackTrace();
                message = "Error adding shift: " + e.getMessage();
                messageType = "error";
            }
        } else {
            message = "Shift name is required.";
            messageType = "error";
        }
    }
%>

<section class="page-header">
    <h1>Shifts</h1>
    <p>Define and manage shift timings.</p>
</section>

<% if (message != null) { %>
<div class="alert <%= "error".equals(messageType) ? "alert-danger" : "alert-success" %>">
    <%= message %>
</div>
<% } %>

<div class="grid-2">
    <div class="card">
        <h2>Add Shift</h2>
        <form method="post" class="form-grid">
            <label>
                Shift Name
                <input type="text" name="shift_name" placeholder="Morning / Evening / Night" required>
            </label>
            <label>
                Start Time
                <input type="time" name="start_time" required>
            </label>
            <label>
                End Time
                <input type="time" name="end_time" required>
            </label>
            <button type="submit" class="btn-primary">Save Shift</button>
        </form>
    </div>

    <div class="card">
        <h2>All Shifts</h2>
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Shift Name</th>
                        <th>Start</th>
                        <th>End</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    try {
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM shifts ORDER BY id DESC");
                        ResultSet rs = ps.executeQuery();
                        while (rs.next()) {
                %>
                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("shift_name") %></td>
                        <td><%= rs.getString("start_time") %></td>
                        <td><%= rs.getString("end_time") %></td>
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
