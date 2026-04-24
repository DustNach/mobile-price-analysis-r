# Análisis de Precios de Móviles con R
# Estudio comparativo de modelos SVM y Regresión Lineal Múltiple

# Cargar librerías
library(e1071)
library(ggplot2)
library(plotly)
library(corrplot)

# Cargar datos (usar dataset de Kaggle)
# data <- read.csv('mobile_price.csv')

# Para demo, crear dataset sintético
set.seed(42)
n <- 2000

data <- data.frame(
  battery_power = rnorm(n, 1500, 500),
  blue = sample(0:1, n, replace = TRUE),
  clock_speed = rnorm(n, 1.5, 0.5),
  dual_sim = sample(0:1, n, replace = TRUE),
  fc = rnorm(n, 5, 3),
  four_g = sample(0:1, n, replace = TRUE),
  int_memory = rnorm(n, 32, 16),
  m_dep = rnorm(n, 0.5, 0.2),
  mobile_wt = rnorm(n, 150, 30),
  n_cores = sample(1:8, n, replace = TRUE),
  pc = rnorm(n, 10, 5),
  px_height = rnorm(n, 800, 200),
  px_width = rnorm(n, 1200, 300),
  ram = rnorm(n, 2000, 1000),
  sc_h = rnorm(n, 12, 3),
  sc_w = rnorm(n, 6, 2),
  talk_time = rnorm(n, 15, 5),
  three_g = sample(0:1, n, replace = TRUE),
  touch_screen = sample(0:1, n, replace = TRUE),
  wifi = sample(0:1, n, replace = TRUE)
)

# Generar precio basado en features (principalmente RAM)
data$price_range <- cut(
  0.4 * scale(data$ram) + 
  0.2 * scale(data$battery_power) + 
  0.1 * scale(data$px_height) + 
  rnorm(n, 0, 0.3),
  breaks = 4,
  labels = c(0, 1, 2, 3)
)
data$price_range <- as.numeric(as.character(data$price_range))

# Análisis de correlación
cat("=== ANÁLISIS DE CORRELACIÓN ===\n")
cor_matrix <- cor(data[, sapply(data, is.numeric)])
cat("\nCorrelación con price_range:\n")
correlations <- sort(cor_matrix[, "price_range"], decreasing = TRUE)
print(head(correlations, 10))

# Visualización de correlación
png("correlation_matrix.png", width = 800, height = 800)
corrplot(cor_matrix, method = "color", type = "upper", 
         tl.col = "black", tl.srt = 45)
dev.off()
cat("\nMatriz de correlación guardada en 'correlation_matrix.png'\n")

# División train/test (75/25)
set.seed(42)
train_idx <- sample(1:nrow(data), 0.75 * nrow(data))
train_data <- data[train_idx, ]
test_data <- data[-train_idx, ]

cat("\n=== DIVISIÓN DE DATOS ===\n")
cat(sprintf("Train set: %d muestras\n", nrow(train_data)))
cat(sprintf("Test set: %d muestras\n", nrow(test_data)))

# Modelo 1: SVM
cat("\n=== MODELO SVM ===\n")
svm_model <- svm(price_range ~ ., data = train_data, kernel = "radial")
svm_pred <- predict(svm_model, test_data)
svm_accuracy <- mean(round(svm_pred) == test_data$price_range)
svm_rmse <- sqrt(mean((svm_pred - test_data$price_range)^2))

cat(sprintf("Accuracy: %.2f%%\n", svm_accuracy * 100))
cat(sprintf("RMSE: %.4f\n", svm_rmse))

# Modelo 2: Regresión Lineal Múltiple
cat("\n=== MODELO REGRESIÓN LINEAL MÚLTIPLE ===\n")
lm_model <- lm(price_range ~ ., data = train_data)
lm_pred <- predict(lm_model, test_data)
lm_accuracy <- mean(round(lm_pred) == test_data$price_range)
lm_rmse <- sqrt(mean((lm_pred - test_data$price_range)^2))

cat(sprintf("Accuracy: %.2f%%\n", lm_accuracy * 100))
cat(sprintf("RMSE: %.4f\n", lm_rmse))

# Visualización 3D interactiva
cat("\n=== GENERANDO VISUALIZACIÓN 3D ===\n")
plot_data <- data[sample(1:nrow(data), 500), ]

fig <- plot_ly(plot_data, 
               x = ~ram, 
               y = ~battery_power, 
               z = ~px_height,
               color = ~as.factor(price_range),
               colors = c('#440154', '#31688e', '#35b779', '#fde724'),
               type = 'scatter3d',
               mode = 'markers',
               marker = list(size = 3)) %>%
  layout(title = 'Análisis 3D: RAM × Battery Power × Pixel Height',
         scene = list(
           xaxis = list(title = 'RAM'),
           yaxis = list(title = 'Battery Power'),
           zaxis = list(title = 'Pixel Height')
         ))

htmlwidgets::saveWidget(fig, "3d_visualization.html")
cat("Visualización 3D guardada en '3d_visualization.html'\n")

# Resumen final
cat("\n=== RESUMEN FINAL ===\n")
cat(sprintf("Correlación RAM con precio: +%.0f%%\n", correlations["ram"] * 100))
cat(sprintf("Mejor modelo: %s\n", 
            ifelse(svm_accuracy > lm_accuracy, "SVM", "Regresión Lineal")))
cat(sprintf("Mejor accuracy: %.2f%%\n", max(svm_accuracy, lm_accuracy) * 100))
cat("\nAnálisis completado exitosamente!\n")
