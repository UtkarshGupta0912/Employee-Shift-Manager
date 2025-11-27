# Employee Shift Management (JSP + JDBC + MySQL)

Simple Employee Shift Management System using **JSP, JDBC, MySQL and Tomcat**.

## 1. Create Database

Open MySQL and run:

```sql
SOURCE db.sql;
```

This will create database `shift_management` and required tables.

If `SOURCE` not working, simply copy content of `db.sql` and run it.

## 2. Configure db.jsp

Open `web/db.jsp` and update:

```java
String jdbcUser = "root";
String jdbcPass = "password";
```

Use your own MySQL username/password.

## 3. Run on Tomcat

1. Open IntelliJ IDEA.
2. Create / import Java Web project and set `web` folder as webapp root.
3. Add Tomcat configuration (use SmartTomcat or normal Tomcat run config).
4. Deploy this project and start server.
5. Open browser: `http://localhost:8080/EmployeeShiftManager/index.jsp` (or the context path you configured).

## 4. Features

- Add employees (name, department, role)
- Define shift types (Morning / Evening / Night etc. + timings)
- Assign shifts to employees with date
- View full schedule, filter by date
- Modern dark theme UI using pure CSS
