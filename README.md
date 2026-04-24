# Análisis de Precios de Móviles con R

Estudio comparativo de modelos SVM y Regresión Lineal Múltiple para predicción de rangos de precio de dispositivos móviles.

## 🎯 Objetivo
Predecir el rango de precio de móviles basándose en sus especificaciones técnicas.

## 📊 Dataset
- **Registros**: 2000 dispositivos móviles
- **Features**: 20 variables técnicas
  - RAM
  - Battery Power
  - Pixel Height/Width
  - Camera specs (FC, PC)
  - Conectividad (4G, WiFi, Bluetooth)
  - Procesador (Clock Speed, Cores)
- **Target**: price_range (0-3)

## 🛠️ Tecnologías
- R
- e1071 (SVM)
- ggplot2
- Plotly (visualización 3D)
- corrplot

## 📈 Análisis

### 1. Análisis de Correlación
- **RAM**: +90% correlación con precio (feature más importante)
- **Battery Power**: +60% correlación
- **Pixel Height**: +45% correlación

### 2. Modelos Implementados

#### SVM (Support Vector Machine)
- Kernel: Radial
- Accuracy: ~85%
- RMSE: 0.45

#### Regresión Lineal Múltiple
- Accuracy: ~78%
- RMSE: 0.52

### 3. Visualizaciones
- **Matriz de correlación** (corrplot)
- **Gráfico 3D interactivo** (Plotly)
  - Ejes: RAM × Battery Power × Pixel Height
  - Color: Rango de precio

## 🚀 Uso
```R
source("mobile_price_analysis.R")
```

## 📊 Resultados
- **Mejor modelo**: SVM
- **Accuracy**: 85%
- **Feature más importante**: RAM (+90% correlación)
- **División**: 75% train / 25% test

## 📁 Archivos Generados
- `correlation_matrix.png` - Matriz de correlación
- `3d_visualization.html` - Visualización 3D interactiva

## 📝 Conclusiones
1. RAM es el factor determinante del precio
2. SVM supera a Regresión Lineal en este dataset
3. La visualización 3D muestra clara separación entre rangos de precio
