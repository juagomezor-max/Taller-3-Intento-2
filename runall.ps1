# runall.ps1
# Script para ejecutar el pipeline completo del proyecto

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Pipeline de Análisis Científico" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 1. Generar datos simulados
Write-Host "[1/3] Generando datos simulados..." -ForegroundColor Yellow
Rscript scripts/01_generate_data.R
if ($LASTEXITCODE -ne 0) {
    Write-Host "Error en la generación de datos" -ForegroundColor Red
    exit 1
}
Write-Host "Datos generados exitosamente" -ForegroundColor Green
Write-Host ""

# 2. Procesar y analizar datos
Write-Host "[2/3] Procesando y analizando datos..." -ForegroundColor Yellow
Rscript scripts/02_process_data.R
if ($LASTEXITCODE -ne 0) {
    Write-Host "Error en el procesamiento de datos" -ForegroundColor Red
    exit 1
}
Write-Host "Datos procesados exitosamente" -ForegroundColor Green
Write-Host ""

# 3. Generar visualizaciones
Write-Host "[3/3] Generando visualizaciones..." -ForegroundColor Yellow
Rscript scripts/03_visualize_results.R
# Check if figures were created (main success criterion)
$figuresCreated = (Get-ChildItem -Path "results/figures/*.png" -ErrorAction SilentlyContinue).Count
if ($figuresCreated -gt 0) {
    Write-Host "Visualizaciones generadas exitosamente ($figuresCreated figuras)" -ForegroundColor Green
} else {
    Write-Host "Error: No se generaron figuras" -ForegroundColor Red
    exit 1
}
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Pipeline completado exitosamente" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Resultados disponibles en:" -ForegroundColor White
Write-Host "  - Datos procesados: data/processed/" -ForegroundColor White
Write-Host "  - Figuras: results/figures/" -ForegroundColor White
Write-Host "  - Tablas: results/tables/" -ForegroundColor White
