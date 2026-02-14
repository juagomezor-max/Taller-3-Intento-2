# Proyecto de Simulación - Taller 3 GPICA

## Descripción
Este proyecto implementa un flujo de trabajo científico completo: generación de datos, análisis y visualización, utilizando Git como herramienta de control de versiones.

## Estructura del Proyecto
```
proyecto/
├── data/
│   ├── raw/          # Datos simulados sin procesar
│   └── processed/    # Datos procesados
├── src/              # Funciones (módulos)
├── scripts/          # Ejecución de simulación, análisis y visualización
├── results/
│   ├── figures/      # Gráficos generados
│   └── tables/       # Tablas generadas
├── renv.lock         # Gestión de dependencias con renv
├── runall.ps1        # Script para ejecutar todo el pipeline
└── README.md         # Este archivo
```

## Entorno Computacional

### Sistema Operativo
- **SO**: Windows
- **Fecha**: 14 de febrero de 2026

### Software Principal
- **R**: [Versión por completar]
- **Git**: 2.53.0.windows.1

### Dependencias de R
Las dependencias del proyecto se gestionan con `renv`. Para instalar:

```r
# Instalar renv si no está disponible
install.packages("renv")

# Restaurar el entorno del proyecto
renv::restore()
```

### Paquetes Principales
- `ggplot2`: Data visualization
- `dplyr`: Data manipulation and transformation
- `tidyr`: Data tidying
- `readr`: Fast reading of delimited files
- `patchwork`: Combining multiple plots (optional)

## Instalación

1. Clone the repository
2. Open R in the project directory
3. Run `renv::restore()` to install dependencies
4. Execute `runall.ps1` to reproduce the complete analysis

## Uso

### Execute Complete Pipeline

To run the entire analysis pipeline:

```powershell
.\runall.ps1
```

### Execute Individual Scripts

Run scripts separately for specific tasks:

```powershell
# 1. Generate simulated data
Rscript scripts/01_generate_data.R

# 2. Process and analyze data
Rscript scripts/02_process_data.R

# 3. Create visualizations
Rscript scripts/03_visualize_results.R
```

## Script Descriptions

### 01_generate_data.R
Generates three types of simulated data:
- **Random Walk**: 50 independent simulations with 100 steps each
- **Exponential Growth**: Growth model with noise (n=100)
- **Correlated Data**: Bivariate normal with r=0.7 (n=200)

All simulations use seed=42 for reproducibility.

### 02_process_data.R
Performs statistical analysis on generated data:
- Calculates summary statistics for random walks
- Fits exponential growth model via linear regression
- Performs correlation and regression analysis
- Conducts hypothesis tests
- Generates summary tables (CSV format)

### 03_visualize_results.R
Creates publication-quality figures:
- Random walk trajectories and aggregate statistics
- Distribution of final positions
- Exponential growth model fit
- Correlation scatter plot with regression line
- Composite figure combining key results

All figures saved at 300 DPI in PNG format.

## Principios de Diseño

Este proyecto implementa varios principios de buenas prácticas en ciencia computacional:

1. **Don't Repeat Yourself (DRY)**: Separación entre `src/` (funciones modulares reutilizables) y `scripts/` (ejecución específica)
2. **Reproducibilidad**: Distinción clara entre datos crudos (`raw/`) y procesados (`processed/`) para documentar el flujo de transformación
3. **Control de versiones**: Todo el desarrollo está documentado con Git
4. **Gestión de dependencias**: Uso de `renv` para asegurar reproducibilidad del entorno

## Autor
[Tu nombre]

## Fecha de Creación
14 de febrero de 2026
