# Diagrama: tiempos entre sucesos X_{N_t+k} y tiempo residual Y_{N_t+1}
# en el intervalo (t, t+s]. Solo usa gráficos base de R.

# Llave horizontal (abre hacia abajo) entre x1 y x2, con base en y y altura h
llave <- function(x1, x2, y, h, lwd = 1.3, col = "black") {
  xm <- (x1 + x2) / 2
  w  <- x2 - x1
  r  <- min(w * 0.12, 0.12)            # radio de las curvas de los extremos
  q  <- seq(0, pi / 2, length.out = 20)
  # mitad izquierda
  xl <- c(x1 + r - r * cos(q), xm - r + r * sin(q))
  yl <- c(y + h/2 * sin(q),    y + h/2 + h/2 * (1 - cos(q)))
  # mitad derecha (simétrica)
  xr <- rev(2 * xm - xl)
  yr <- rev(yl)
  lines(c(xl, xr), c(yl, yr), lwd = lwd, col = col)
}

dibujar <- function() {
  par(mar = c(1, 1, 1, 1), family = "serif")
  plot(NA, xlim = c(0, 10.2), ylim = c(-1.1, 2.35), axes = FALSE,
       xlab = "", ylab = "", asp = NA)

  # Eje temporal con flecha
  arrows(0, 0, 10, 0, length = 0.12, lwd = 2.5, angle = 20)
  text(10.15, 0, "t", font = 2, cex = 1.5)

  # Posiciones de los sucesos y de t, t+s
  p <- c(Nt = 1.6, t = 2.9, N1 = 3.5, N2 = 4.5, Nm1 = 6.9, Nm = 8.5, ts = 9.4)

  # Marcas de los sucesos
  for (x in p[c("Nt", "N1", "N2", "Nm1", "Nm")])
    segments(x, -0.12, x, 0.12, lwd = 1.3)

  # Extremos del intervalo (t, t+s]
  azul <- "#1F5FA8"
  text(p["t"],  0.02, "(", col = "#C0392B", cex = 1.8)
  text(p["ts"], 0.02, "]", col = azul, cex = 1.8, font = 2)
  text(p["t"],  -0.45, "t",   col = azul, cex = 1.2)
  text(p["ts"], -0.45, "t+s", col = azul, cex = 1.2)

  # Etiquetas de los sucesos
  yl <- -0.9
  text(0.35, yl, "sucesos", font = 3, cex = 1.2)
  text(p["Nt"],  yl, expression(N[t]),             cex = 1.15)
  text(p["N1"],  yl, expression(N[t] + 1),         cex = 1.15)
  text(p["N2"],  yl, expression(N[t] + 2),         cex = 1.15)
  text(p["Nm1"], yl, expression(N[t] + (m - 1)),   cex = 1.15)
  text(p["Nm"],  yl, expression(N[t] + m),         cex = 1.15)

  # Llaves y etiquetas superiores
  llave(p["Nt"], p["N1"], 1.45, 0.35)
  text((p["Nt"] + p["N1"]) / 2, 2.1, expression(X[N[t] + 1]), cex = 1.3)

  llave(p["t"], p["N1"], 0.45, 0.3)
  text((p["t"] + p["N1"]) / 2, 1.05, expression(Y[N[t] + 1]), cex = 1.2)

  llave(p["N1"], p["N2"], 0.45, 0.3)
  text((p["N1"] + p["N2"]) / 2, 1.05, expression(X[N[t] + 2]), cex = 1.2)

  llave(p["Nm1"], p["Nm"], 0.45, 0.3)
  text((p["Nm1"] + p["Nm"]) / 2, 1.05, expression(X[N[t] + m]), cex = 1.2)

  # Puntos suspensivos
  points(seq(5.0, 6.6, length.out = 14), rep(0.6, 14), pch = 16, cex = 0.45)
}

# En pantalla
dibujar()

# Guardar en PNG (descomenta si lo necesitas)
# png("sucesos.png", width = 1600, height = 520, res = 200); dibujar(); dev.off()
