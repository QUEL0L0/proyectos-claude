// El resto del código se mantiene igual, solo modificaré la función drawSmoothPostures()

void drawSmoothPostures() {
  // Calcular el ángulo de rotación basado en la posición del ratón
  angle = atan2(mouseY - height / 2, mouseX - width / 2);

  // Dibujar posturas según visibilidad original
  if (posture1Visible) {
    drawPosture1();
  }
  
  if (posture2Visible) {
    drawPosture2();
  }
}

// El resto del código permanece igual al anterior
