<%@ include file="includes/header.jsp" %>
<%@ include file="db.jsp" %>

<%
    int empCount = 0;
    int shiftCount = 0;
    int assignmentCount = 0;

    try {
        PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM employees");
        ResultSet rs1 = ps1.executeQuery();
        if (rs1.next()) empCount = rs1.getInt(1);

        PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) FROM shifts");
        ResultSet rs2 = ps2.executeQuery();
        if (rs2.next()) shiftCount = rs2.getInt(1);

        PreparedStatement ps3 = con.prepareStatement("SELECT COUNT(*) FROM employee_shifts");
        ResultSet rs3 = ps3.executeQuery();
        if (rs3.next()) assignmentCount = rs3.getInt(1);

        rs1.close(); rs2.close(); rs3.close();
        ps1.close(); ps2.close(); ps3.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<section class="page-header">
    <h1>Dashboard</h1>
    <p>Quick overview of employees, shifts and assignments.</p>
</section>

<section class="grid-3">
    <div class="card metric-card">
        <span class="card-label">Total Employees</span>
        <span class="card-value"><%= empCount %></span>
    </div>
    <div class="card metric-card">
        <span class="card-label">Shift Types</span>
        <span class="card-value"><%= shiftCount %></span>
    </div>
    <div class="card metric-card">
        <span class="card-label">Assignments</span>
        <span class="card-value"><%= assignmentCount %></span>
    </div>
</section>

<section class="card info-card">
    <h2>How this project works</h2>
    <ul>
        <li>Built using <strong>JSP + JDBC + MySQL + Tomcat</strong>.</li>
        <li>Use <strong>Employees</strong> page to add and manage employees.</li>
        <li>Use <strong>Shifts</strong> page to define shift timings.</li>
        <li>Use <strong>Assign Shift</strong> to allocate shifts to employees.</li>
        <li>Check <strong>View Schedule</strong> for daily shift overview.</li>
    </ul>
</section>

<%@ include file="includes/footer.jsp" %>
