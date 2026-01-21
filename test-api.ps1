# Script de prueba de API REST - POST y GET

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "PRUEBAS DE API REST - Inventory Service" -ForegroundColor Green
Write-Host "========================================`n" -ForegroundColor Green

$baseUrl = "http://localhost:8080"

# 1. PETICIÓN POST - Crear un nuevo producto
Write-Host "1. POST - Crear nuevo producto" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan

$producto1 = @{
    nombre = "Laptop DELL"
    cantidad = 5
    precio = 1299.99
} | ConvertTo-Json

Write-Host "`nURL: $baseUrl/api/productos" -ForegroundColor Yellow
Write-Host "Método: POST" -ForegroundColor Yellow
Write-Host "Content-Type: application/json" -ForegroundColor Yellow
Write-Host "`nBody:"
Write-Host $producto1 -ForegroundColor White

Write-Host "`nEjecutando peticion POST..." -ForegroundColor Magenta

try {
    $response1 = Invoke-WebRequest -Uri "$baseUrl/api/productos" `
        -Method Post `
        -ContentType "application/json" `
        -Body $producto1 `
        -ErrorAction Stop
    
    Write-Host "`nRespuesta (201 Created):" -ForegroundColor Green
    Write-Host ($response1.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10) -ForegroundColor Green
} catch {
    Write-Host "`nError: $_" -ForegroundColor Red
}

# 2. PETICIÓN POST - Crear otro producto
Write-Host "`n`n2. POST - Crear otro producto" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan

$producto2 = @{
    nombre = "Mouse Logitech"
    cantidad = 50
    precio = 29.99
} | ConvertTo-Json

Write-Host "`nURL: $baseUrl/api/productos" -ForegroundColor Yellow
Write-Host "Método: POST" -ForegroundColor Yellow
Write-Host "Content-Type: application/json" -ForegroundColor Yellow
Write-Host "`nBody:"
Write-Host $producto2 -ForegroundColor White

Write-Host "`nEjecutando peticion POST..." -ForegroundColor Magenta

try {
    $response2 = Invoke-WebRequest -Uri "$baseUrl/api/productos" `
        -Method Post `
        -ContentType "application/json" `
        -Body $producto2 `
        -ErrorAction Stop
    
    Write-Host "`nRespuesta (201 Created):" -ForegroundColor Green
    Write-Host ($response2.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10) -ForegroundColor Green
} catch {
    Write-Host "`nError: $_" -ForegroundColor Red
}

# 3. PETICIÓN GET - Obtener todos los productos
Write-Host "`n`n3. GET - Obtener todos los productos" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan

Write-Host "`nURL: $baseUrl/api/productos" -ForegroundColor Yellow
Write-Host "Método: GET" -ForegroundColor Yellow
Write-Host "`nEjecutando peticion GET..." -ForegroundColor Magenta

try {
    $response3 = Invoke-WebRequest -Uri "$baseUrl/api/productos" `
        -Method Get `
        -ErrorAction Stop
    
    Write-Host "`nRespuesta (200 OK):" -ForegroundColor Green
    Write-Host ($response3.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10) -ForegroundColor Green
} catch {
    Write-Host "`nError: $_" -ForegroundColor Red
}

# 4. PETICIÓN GET - Obtener producto por ID
Write-Host "`n`n4. GET - Obtener producto por ID" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan

Write-Host "`nURL: $baseUrl/api/productos/1" -ForegroundColor Yellow
Write-Host "Método: GET" -ForegroundColor Yellow
Write-Host "`nEjecutando peticion GET..." -ForegroundColor Magenta

try {
    $response4 = Invoke-WebRequest -Uri "$baseUrl/api/productos/1" `
        -Method Get `
        -ErrorAction Stop
    
    Write-Host "`nRespuesta (200 OK):" -ForegroundColor Green
    Write-Host ($response4.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10) -ForegroundColor Green
} catch {
    Write-Host "`nError: $_" -ForegroundColor Red
}

Write-Host "`n`n========================================" -ForegroundColor Green
Write-Host "PRUEBAS COMPLETADAS" -ForegroundColor Green
Write-Host "========================================`n" -ForegroundColor Green
