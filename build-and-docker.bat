@echo off
setlocal enabledelayedexpansion

REM Cambiar a la carpeta del proyecto
cd /d "%~dp0inventory-service"

echo.
echo ==========================================
echo BUILDING MAVEN PROJECT
echo ==========================================
echo Current directory: %CD%
echo.

call mvn clean package -DskipTests -q

if not errorlevel 0 (
    echo.
    echo ERROR: Maven build failed!
    echo.
    pause
    exit /b 1
)

echo Maven build completed successfully!
echo.

REM Verificar que el JAR existe
if exist "target\inventory-service-1.0.0.jar" (
    echo JAR file: target\inventory-service-1.0.0.jar
    echo.
    echo ==========================================
    echo BUILDING DOCKER IMAGE
    echo ==========================================
    echo.
    
    call docker build -t inventory-service:latest .
    
    if errorlevel 0 (
        echo.
        echo ==========================================
        echo DOCKER IMAGE CREATED SUCCESSFULLY!
        echo ==========================================
        echo Image name: inventory-service:latest
        echo.
        echo Running container on port 8080...
        echo.
        
        call docker run -p 8080:8080 --name inventory-app inventory-service:latest
    ) else (
        echo.
        echo ERROR: Docker build failed!
        echo.
    )
) else (
    echo ERROR: JAR file not found!
    echo.
)

pause
