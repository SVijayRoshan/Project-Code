<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Form</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 40px; background-color: #f4f7f6; color: #333; }
        .container { background-color: white; padding: 40px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); max-width: 500px; margin: auto; }
        h1 { color: #2c3e50; text-align: center; margin-bottom: 30px; }
        form { display: flex; flex-direction: column; }
        label { margin-top: 15px; font-weight: 600; color: #34495e; }
        input[type="text"], input[type="email"] { padding: 12px; margin-top: 8px; border: 1px solid #bdc3c7; border-radius: 5px; font-size: 16px; transition: border-color 0.3s; }
        input[type="text"]:focus, input[type="email"]:focus { border-color: #3498db; outline: none; }
        button { margin-top: 30px; padding: 15px; background-color: #3498db; color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; font-weight: bold; transition: background-color 0.3s; }
        button:hover { background-color: #2980b9; }
        .back-link { display: block; text-align: center; margin-top: 20px; text-decoration: none; color: #7f8c8d; transition: color 0.3s; }
        .back-link:hover { color: #34495e; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Save Employee</h1>
        <form action="/saveEmployee" method="POST">
            <input type="hidden" name="id" value="${employee.id}" />

            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="${employee.name}" required placeholder="Enter full name" />

            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="${employee.email}" required placeholder="Enter email address" />

            <label for="department">Department:</label>
            <input type="text" id="department" name="department" value="${employee.department}" required placeholder="Enter department" />

            <button type="submit">Save Employee</button>
        </form>
        <a href="/" class="back-link">&larr; Back to Employee List</a>
    </div>
</body>
</html>
