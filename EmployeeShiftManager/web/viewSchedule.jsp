<%@ page import="java.sql.*" %>
<%@ include file="includes/header.jsp" %>
<%@ include file="db.jsp" %>

<%
    String filterDate = request.getParameter("date");
    String sql = "SELECT es.id, e.name, e.department, s.shift_name, s.start_time, s.end_time, es.shift_date " +
                 "FROM employee_shifts es " +
                 "JOIN employees e ON es.employee_id = e.id " +
                 "JOIN shifts s ON es.shift_id = s.id ";

    if (filterDate != null && filterDate.length() > 0) {
        sql += "WHERE es.shift_date = ? ORDER BY es.shift_date DESC";
    } else {
        sql += "ORDER BY es.shift_date DESC";
    }

    PreparedStatement ps = null;
    ResultSet rs = null;
    try {
        ps = con.prepareStatement(sql);
        if (filterDate != null && filterDate.length() > 0) {
            ps.setDate(1, java.sql.Date.valueOf(filterDate));
        }
        rs = ps.executeQuery();
%>

<section class="page-header">
    <h1>Shift Schedule</h1>
    <p>View all assigned shifts, optionally filter by date.</p>
</section>

<div class="card">
    <form method="get" class="filter-bar">
        <label>
            Date
            <input type="date" name="date" value="<%= filterDate != null ? filterDate : "" %>">
        </label>
        <button type="submit" class="btn-secondary">Filter</button>
        <a href="viewSchedule.jsp" class="btn-ghost">Clear</a>
    </form>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Employee</th>
                    <th>Department</th>
                    <th>Shift</th>
                    <th>Start</th>
                    <th>End</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
            <%
                while (rs.next()) {
            %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("department") %></td>
                    <td><%= rs.getString("shift_name") %></td>
                    <td><%= rs.getString("start_time") %></td>
                    <td><%= rs.getString("end_time") %></td>
                    <td><%= rs.getDate("shift_date") %></td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>
</div>

<%
        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<%@ include file="includes/footer.jsp" %>
