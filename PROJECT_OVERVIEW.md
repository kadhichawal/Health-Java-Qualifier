# Bajaj Finserv Health Java Qualifier - Quick Overview

## 🎯 What This Application Does

This Spring Boot application automatically completes the Bajaj Finserv Health Java qualifier process on startup:

1. **Generates a webhook** by sending a POST request to the hiring API
2. **Receives an access token** (JWT) for authentication
3. **Solves a SQL problem** based on the registration number (REG12347)
4. **Submits the solution** using the JWT token
5. **Exits successfully** after completion

## 🚀 Quick Start

```bash
# Run the application
java -jar target/bajaj-finserv-health-qualifier-1.0.0.jar

# Or build and run
mvn clean package
java -jar target/bajaj-finserv-health-qualifier-1.0.0.jar
```

## 📊 Test Results

✅ **Webhook Generation**: SUCCESS  
✅ **SQL Problem Solving**: SUCCESS (Question 1 - Department with highest average salary)  
✅ **Solution Submission**: SUCCESS  
✅ **JWT Authentication**: SUCCESS  

## 📁 Key Files

- **`bajaj-finserv-health-qualifier-1.0.0.jar`** - Executable JAR file (~45MB)
- **`README.md`** - Detailed setup and usage instructions
- **`SUBMISSION_SUMMARY.md`** - Complete submission documentation
- **`verify_setup.sh`** - Verification script

## 🔧 Technical Stack

- **Java 17+**
- **Spring Boot 3.2.0**
- **H2 Database** (in-memory)
- **Maven** build tool
- **JWT** token handling

## 📝 Registration Number Logic

- **REG12347** → Last two digits: **47**
- **47 is odd** → **Question 1**: Find department with highest average salary
- **Generated SQL**:
  ```sql
  SELECT d.name as department_name, 
         AVG(e.salary) as avg_salary
  FROM departments d
  JOIN employees e ON d.name = e.department
  GROUP BY d.name
  ORDER BY avg_salary DESC
  LIMIT 1;
  ```

## 🎉 Status

**✅ COMPLETED SUCCESSFULLY - READY FOR SUBMISSION**

All requirements met, tested, and verified working.
