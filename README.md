# Bajaj Finserv Health Java Qualifier

This is a Spring Boot application built for the Bajaj Finserv Health Java qualifier round. The application automatically executes a complete qualifier process on startup without requiring any manual intervention.

## Project Overview

The application performs the following steps automatically on startup:

1. **Webhook Generation**: Sends a POST request to generate a webhook and receive an access token
2. **Database Initialization**: Creates sample employee and department data in an H2 in-memory database
3. **SQL Problem Solving**: Determines the question based on registration number and generates the appropriate SQL query
4. **Solution Submission**: Submits the SQL solution to the webhook URL using the JWT token

## Features

- **Automatic Execution**: Runs on application startup using `@EventListener(ApplicationReadyEvent.class)`
- **Dynamic Question Selection**: Automatically selects between Question 1 (odd regNo) and Question 2 (even regNo)
- **H2 In-Memory Database**: Uses H2 database for data storage and SQL problem solving
- **RESTful API Integration**: Uses RestTemplate for HTTP communication
- **JWT Token Handling**: Properly handles JWT tokens in Authorization headers

## Technology Stack

- **Java 17**
- **Spring Boot 3.2.0**
- **Spring Data JPA**
- **H2 Database**
- **Maven**

## Project Structure

```
src/main/java/com/bajaj/qualifier/
├── BajajQualifierApplication.java    # Main application class
├── config/
│   └── RestTemplateConfig.java       # RestTemplate configuration
├── dto/
│   ├── WebhookRequest.java           # Webhook generation request DTO
│   ├── WebhookResponse.java          # Webhook generation response DTO
│   └── SolutionRequest.java          # Solution submission request DTO
├── entity/
│   ├── Employee.java                 # Employee entity
│   └── Department.java               # Department entity
├── repository/
│   ├── EmployeeRepository.java       # Employee repository
│   └── DepartmentRepository.java     # Department repository
└── service/
    └── QualifierService.java         # Main business logic service
```

## Setup Instructions

### Prerequisites
- Java 17 or higher
- Maven 3.6 or higher

### Building the Application

1. Clone the repository:
```bash
git clone <repository-url>
cd bajaj-finserv-health-qualifier
```

2. Build the project:
```bash
mvn clean compile
```

3. Create the JAR file:
```bash
mvn clean package
```

The JAR file will be created in the `target/` directory.

### Running the Application

1. **Run with Maven:**
```bash
mvn spring-boot:run
```

2. **Run with JAR:**
```bash
java -jar target/bajaj-finserv-health-qualifier-1.0.0.jar
```

## How It Works

### 1. Webhook Generation
- On startup, the application sends a POST request to:
  `https://bfhldevapigw.healthrx.co.in/hiring/generateWebhook/JAVA`
- Request body contains:
  ```json
  {
    "name": "John Doe",
    "regNo": "REG12347",
    "email": "john@example.com"
  }
  ```

### 2. Question Selection
- The application extracts the last two digits from the registration number (REG12347 → 47)
- Since 47 is odd, it solves Question 1: "Find the department with the highest average salary"

### 3. SQL Problem Solving
- **Question 1 (Odd regNo)**: Finds department with highest average salary
- **Question 2 (Even regNo)**: Finds employees with salary greater than average

### 4. Solution Submission
- Submits the SQL query to:
  `https://bfhldevapigw.healthrx.co.in/hiring/testWebhook/JAVA`
- Uses the JWT token received from step 1 in the Authorization header

## Sample SQL Queries

### Question 1 (Department with Highest Average Salary)
```sql
SELECT d.name as department_name, 
       AVG(e.salary) as avg_salary
FROM departments d
JOIN employees e ON d.name = e.department
GROUP BY d.name
ORDER BY avg_salary DESC
LIMIT 1;
```

### Question 2 (Employees with Above-Average Salary)
```sql
SELECT name, department, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;
```

## Database Schema

The application creates two main tables:

### Employees Table
- `id` (Primary Key)
- `name` (Employee name)
- `department` (Department name)
- `salary` (Employee salary)
- `hire_date` (Hire date)

### Departments Table
- `id` (Primary Key)
- `name` (Department name)
- `location` (Department location)

## Configuration

The application uses the following configuration:
- **Port**: 8080
- **Database**: H2 in-memory database
- **JPA**: Hibernate with automatic table creation
- **Logging**: DEBUG level for detailed execution logs

## Monitoring and Debugging

- **H2 Console**: Available at `http://localhost:8080/h2-console`
- **Logs**: Check console output for detailed execution steps
- **Database**: In-memory H2 database with sample data

## Error Handling

The application includes comprehensive error handling:
- Webhook generation failures
- Database initialization errors
- Solution submission failures
- Network communication errors

## Output

The application provides detailed console output showing:
- Each step of the qualifier process
- Success/failure status of each operation
- Generated SQL queries
- API responses

## Notes

- No controllers or endpoints are exposed - the application runs automatically on startup
- Uses RestTemplate for HTTP communication as required
- JWT token is properly handled in the Authorization header
- The application is designed to be self-contained and requires no manual intervention

## Troubleshooting

1. **Port conflicts**: Change `server.port` in `application.properties`
2. **Database issues**: Check H2 console at `/h2-console`
3. **Network issues**: Verify internet connectivity for API calls
4. **JWT issues**: Ensure proper token handling in headers

## License

This project is created for the Bajaj Finserv Health Java qualifier round.
