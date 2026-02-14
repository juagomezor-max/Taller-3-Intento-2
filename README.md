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
- `ggplot2`: Visualización de datos
- `dplyr`: Manipulación de datos
- [Agregar otros paquetes según sea necesario]

## Instalación

1. Clonar el repositorio
2. Abrir R en el directorio del proyecto
3. Ejecutar `renv::restore()` para instalar las dependencias
4. Ejecutar `runall.ps1` para reproducir el análisis completo

## Uso

Para ejecutar el pipeline completo:

```powershell
.\runall.ps1
```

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
