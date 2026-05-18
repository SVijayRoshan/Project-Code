# Full Stack Java Employee Management System

This is a comprehensive full-stack Java application designed as a practical implementation of concepts taught across industry-standard curriculum patterns and popular Udemy courses, including:
*   **"Full Stack Java Developer"**
*   **"Java and Spring Framework for Beginners with Spring Boot"**
*   **"Master Hibernate and JPA with Spring Boot in 100 Steps"**

It demonstrates how to build a modern, data-driven web application and robust REST APIs using standard Java enterprise technologies, adhering to best practices like Constructor Injection, Input Validation, and Global Exception Handling.

## 🚀 Technology Stack

*   **Java 17**: Core programming language.
*   **Spring Boot 3.2.x**: Application framework for rapid development.
*   **Spring MVC**: For handling web requests, routing, and form submissions.
*   **Spring Data JPA / Hibernate**: Advanced ORM for database operations and querying.
*   **H2 Database**: In-memory relational database for immediate, zero-configuration real-time execution.
*   **JSP (JavaServer Pages) & JSTL**: Server-side rendering for the dynamic frontend web views.
*   **Spring Boot Validation API**: Ensuring data integrity before database transactions.
*   **Spring Boot Actuator**: Production-ready endpoints for application monitoring and health checks.

## ✨ Features Implemented

### 1. Robust RESTful APIs
*   Exposes a full set of JSON-based REST API endpoints for external consumption.
*   Utilizes `ResponseEntity` to return accurate HTTP Status Codes (`200 OK`, `201 CREATED`, `400 BAD REQUEST`, `404 NOT FOUND`).
*   Implements **Dependency Injection best practices** using Constructor Injection (instead of field-level `@Autowired`).

### 2. Advanced Spring Data JPA
*   Real-time Database CRUD operations persisted to an H2 database.
*   **Derived Query Methods**: Clean query abstractions (e.g., `findByDepartment`).
*   **Custom JPQL Queries**: Using `@Query` to perform specific database searches (e.g., partial name matches).

### 3. Global Exception Handling & Validation
*   **`@ControllerAdvice`**: Intercepts exceptions globally to prevent application crashes and raw stack traces.
*   **Structured Error Responses**: Returns clean JSON `ErrorDetails` containing a timestamp, error message, and descriptions.
*   **Input Validation**: Uses `@Valid`, `@NotBlank`, `@Email`, and `@Size` constraints to ensure data integrity. Automatically returns validation failure details.

### 4. Dynamic Web User Interface (MVC)
*   Clear MVC (Model-View-Controller) architecture.
*   Frontend templates built using JSP and JSTL for dynamic HTML generation.
*   Captures and displays validation errors directly on the Employee form.

### 5. Application Monitoring
*   Integrated **Spring Boot Actuator** to track application health and metrics.

## 🛠 How to Run Locally

### Prerequisites
Make sure you have Java 17 and Maven installed on your machine.
```bash
brew install openjdk@17
brew install maven
```

### Starting the Application
1.  Navigate to the project directory:
    ```bash
    cd "/Users/vijayroshan/Desktop/project code/java full stack"
    ```
2.  Start the Spring Boot application using Maven:
    ```bash
    mvn spring-boot:run
    ```

## 🌐 Application Endpoints

Once the application is running (by default on port `8080`), you can access the following environments:

### Web Interface (Frontend)
*   **Home Page (Employee Dashboard):** [http://localhost:8080/](http://localhost:8080/)
*   **Add Employee Form:** [http://localhost:8080/showNewEmployeeForm](http://localhost:8080/showNewEmployeeForm)

### REST API (Backend)
*   **Get All Employees:** `GET http://localhost:8080/api/employees`
*   **Get Employee by ID:** `GET http://localhost:8080/api/employees/{id}`
*   **Create Employee:** `POST http://localhost:8080/api/employees` (Requires JSON body)
*   **Delete Employee:** `DELETE http://localhost:8080/api/employees/{id}`
*   **Search by Department:** `GET http://localhost:8080/api/employees/department/{department}`
*   **Search by Name (Partial):** `GET http://localhost:8080/api/employees/search?name={name}`

### Database & Monitoring Consoles
*   **H2 Database Console:** [http://localhost:8080/h2-console](http://localhost:8080/h2-console)
    *   *JDBC URL:* `jdbc:h2:mem:testdb`
    *   *User Name:* `sa`
    *   *Password:* *(leave blank)*
*   **Actuator Health Check:** [http://localhost:8080/actuator/health](http://localhost:8080/actuator/health)
