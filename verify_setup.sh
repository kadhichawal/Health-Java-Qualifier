#!/bin/bash

echo "=========================================="
echo "Bajaj Finserv Health Java Qualifier"
echo "Project Verification Script"
echo "=========================================="

echo ""
echo "1. Checking Java version..."
java -version

echo ""
echo "2. Checking Maven version..."
mvn -version

echo ""
echo "3. Checking project structure..."
echo "Source files:"
find src -name "*.java" | wc -l | xargs echo "  Java files:"
find src -name "*.xml" | wc -l | xargs echo "  XML files:"
find src -name "*.properties" | wc -l | xargs echo "  Properties files:"

echo ""
echo "4. Checking JAR file..."
if [ -f "target/bajaj-finserv-health-qualifier-1.0.0.jar" ]; then
    echo "  ✅ JAR file exists"
    echo "  📁 Size: $(ls -lh target/bajaj-finserv-health-qualifier-1.0.0.jar | awk '{print $5}')"
    echo "  📅 Created: $(ls -la target/bajaj-finserv-health-qualifier-1.0.0.jar | awk '{print $6, $7, $8}')"
else
    echo "  ❌ JAR file not found"
fi

echo ""
echo "5. Checking JAR contents..."
if [ -f "target/bajaj-finserv-health-qualifier-1.0.0.jar" ]; then
    echo "  Main class found: $(jar -tf target/bajaj-finserv-health-qualifier-1.0.0.jar | grep "BajajQualifierApplication.class" | head -1)"
    echo "  Spring Boot loader: $(jar -tf target/bajaj-finserv-health-qualifier-1.0.0.jar | grep "spring-boot-loader" | head -1)"
fi

echo ""
echo "6. Project files:"
echo "  📄 pom.xml: $(if [ -f "pom.xml" ]; then echo "✅"; else echo "❌"; fi)"
echo "  📄 README.md: $(if [ -f "README.md" ]; then echo "✅"; else echo "❌"; fi)"
echo "  📄 SUBMISSION_SUMMARY.md: $(if [ -f "SUBMISSION_SUMMARY.md" ]; then echo "✅"; else echo "❌"; fi)"
echo "  📁 src/: $(if [ -d "src" ]; then echo "✅"; else echo "❌"; fi)"
echo "  📁 target/: $(if [ -d "target" ]; then echo "✅"; else echo "❌"; fi)"

echo ""
echo "=========================================="
echo "Verification Complete!"
echo "=========================================="
echo ""
echo "To run the application:"
echo "  java -jar target/bajaj-finserv-health-qualifier-1.0.0.jar"
echo ""
echo "To rebuild the project:"
echo "  mvn clean package"
echo ""
echo "To view H2 database console (if running):"
echo "  http://localhost:8080/h2-console"
echo "=========================================="
