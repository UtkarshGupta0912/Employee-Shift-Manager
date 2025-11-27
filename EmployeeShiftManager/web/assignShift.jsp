<%@ page import="java.sql.*" %>
<%@ include file="includes/header.jsp" %>
<%@ include file="db.jsp" %>

<%
    String message = null;
    String messageType = "success";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String empId = request.getParameter("employee_id");
        String shiftId = request.getParameter("shift_id");
        String date = request.getParameter("shift_date");

        if (empId != null && shiftId != null && date != null &&
            empId.length() > 0 && shiftId.length() > 0 && date.length() > 0) {
            try {
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO employee_shifts (employee_id, shift_id, shift_date) VALUES (?, ?, ?)"
                );
                ps.setInt(1, Integer.parseInt(empId));
                ps.setInt(2, Integer.parseInt(shiftId));
                ps.setDate(3, java.sql.Date.valueOf(date));
                ps.executeUpdate();
                ps.close();
                message = "Shift assigned successfully!";
            } catch (Exception e) {
                e.printStackTrace();
                message = "Error assigning shift: " + e.getMessage();
                messageType = "error";
            }
        } else {
            message = "Please select employee, shift and date.";
            messageType = "error";
        }
    }
%>

<section class="page-header">
    <h1>Assign Shift</h1>
    <p>Assign shifts to employees.</p>
</section>

<% if (message != null) { %>
<div class="alert <%= "error".equals(messageType) ? "alert-danger" : "alert-success" %>">
    <%= message %>
</div>
<% } %>

<div class="card">
    <h2>Assign</h2>
    <form method="post" class="form-grid">
        <label>
            Employee
            <select name="employee_id" required>
                <option value="">-- Select Employee --</option>
                <%
                    try {
                        PreparedStatement ps = con.prepareStatement("SELECT id, name FROM employees ORDER BY name");
                        ResultSet rs = ps.executeQuery();
                        while (rs.next()) {
                %>
                    <option value="<%= rs.getInt("id") %>"><%= rs.getString("name") %></option>
                <%
                        }
                        rs.close();
                        ps.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
            </select>
        </label>

        <label>
            Shift
            <select name="shift_id" required>
                <option value="">-- Select Shift --</option>
                <%
                    try {
                        PreparedStatement ps2 = con.prepareStatement("SELECT id, shift_name FROM shifts ORDER BY shift_name");
                        ResultSet rs2 = ps2.executeQuery();
                        while (rs2.next()) {
                %>
                    <option value="<%= rs2.getInt("id") %>"><%= rs2.getString("shift_name") %></option>
                <%
                        }
                        rs2.close();
                        ps2.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
            </select>
        </label>

        <label>
            Date
            <input type="date" name="shift_date" required>
        </label>

        <button type="submit" class="btn-primary">Assign</button>
    </form>
</div>

<%@ include file="includes/footer.jsp" %>
