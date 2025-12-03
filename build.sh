#!/bin/bash
# Telasoluna Application Build Script

echo "=========================================="
echo "Telasoluna Application Build Script"
echo "=========================================="

# Check if Maven is installed
if ! command -v mvn &> /dev/null; then
    echo "ERROR: Maven is not installed or not in PATH"
    echo "Please install Maven first: https://maven.apache.org/download.cgi"
    exit 1
fi

# Check if Java is installed
if ! command -v java &> /dev/null; then
    echo "ERROR: Java is not installed or not in PATH"
    echo "Please install Java JDK 11 or higher"
    exit 1
fi

echo ""
echo "Maven version:"
mvn --version
echo ""
echo "Java version:"
java -version
echo ""

# Clean and install
echo "Starting Maven clean install..."
mvn clean install

if [ $? -ne 0 ]; then
    echo "ERROR: Build failed!"
    exit 1
fi

echo ""
echo "=========================================="
echo "Build completed successfully!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Setup MySQL database: mysql -u root -p < src/main/resources/db/init.sql"
echo "2. Start the application: mvn tomcat:run"
echo "3. Access: http://localhost:8080/telasoluna-app/auth/login"
echo ""
