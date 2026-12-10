void drawSmoothPostures() {
  // Transición suave entre posturas
  if (posture1Visible && posture2Visible) {
    // Ambas posturas visibles
    posture1Alpha = min(posture1Alpha + 15, 255);
    posture2Alpha = min(posture2Alpha + 15, 255);
  } else if (posture1Visible) {
    posture1Alpha = min(posture1Alpha + 15, 255);
    posture2Alpha = max(posture2Alpha - 15, 0);
  } else if (posture2Visible) {
    posture2Alpha = min(posture2Alpha + 15, 255);
    posture1Alpha = max(posture1Alpha - 15, 0);
  } else {
    posture1Alpha = max(posture1Alpha - 15, 0);
    posture2Alpha = max(posture2Alpha - 15, 0);
  }
  
  // Calcular el ángulo de rotación basado en la posición del ratón
  angle = atan2(mouseY - height / 2, mouseX - width / 2);

  // Dibujar con opacidad
  if (posture1Alpha > 0) {
    drawPosture1();
  }
  
  if (posture2Alpha > 0) {
    drawPosture2();
  }
}
