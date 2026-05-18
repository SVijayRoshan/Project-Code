<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Management System</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 40px; background-color: #f4f7f6; color: #333; }
        .container { max-width: 1000px; margin: auto; }
        h1 { color: #2c3e50; text-align: center; margin-bottom: 30px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); background-color: white; border-radius: 8px; overflow: hidden; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #34495e; color: white; font-weight: 600; }
        tr:hover { background-color: #f5f5f5; }
        .btn { display: inline-block; padding: 10px 20px; background-color: #27ae60; color: white; text-decoration: none; border-radius: 5px; font-weight: bold; transition: background-color 0.3s; }
        .btn:hover { background-color: #2ecc71; }
        .btn-edit { background-color: #f39c12; padding: 8px 12px; font-size: 14px; margin-right: 5px; }
        .btn-edit:hover { background-color: #f1c40f; }
        .btn-delete { background-color: #e74c3c; padding: 8px 12px; font-size: 14px; }
        .btn-delete:hover { background-color: #c0392b; }
        .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Employee Management System</h1>
        <div class="top-bar">
            <a href="/showNewEmployeeForm" class="btn">Add New Employee</a>
            <span style="color: #7f8c8d; font-style: italic;">Spring Boot + JSP + JPA + REST</span>
        </div>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Department</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="employee" items="${listEmployees}">
                    <tr>
                        <td>${employee.id}</td>
                        <td>${employee.name}</td>
                        <td>${employee.email}</td>
                        <td>${employee.department}</td>
                        <td>
                            <a href="/showFormForUpdate/${employee.id}" class="btn btn-edit">Edit</a>
                            <a href="/deleteEmployee/${employee.id}" class="btn btn-delete" onclick="return confirm('Are you sure you want to delete this employee?');">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty listEmployees}">
                    <tr>
                        <td colspan="5" style="text-align: center; padding: 30px; color: #7f8c8d;">No employees found. Please add a new one.</td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</body>
</html>
