void keyPressed() {
  // Cambio de colores de fondo
  if (key == 'b') {
    backgroundColor = color(255);  // Blanco
  } else if (key == 'v') {
    backgroundColor = color(#8A4FFF);  // Violeta
  } else if (key == 'n') {
    backgroundColor = color(0);  // Negro
  } else if (key == 'm') {
    backgroundColor = originalBackgroundColor;  // Volver al color original
  }

  // Detectar teclas presionadas para alternar entre posturas
  if (key == '1') {
    posture1Visible = !posture1Visible;
    posture2Visible = false; // Apagar la otra postura al activar esta
  } else if (key == '2') {
    posture2Visible = !posture2Visible;
    posture1Visible = false; // Apagar la otra postura al activar esta
  } else if (key == '3') {
    // CAMBIO: Al pulsar 3, ambas posturas estarán visibles
    posture1Visible = true;
    posture2Visible = true;
  }
  
  // Reiniciar instrucciones al presionar cualquier tecla
  if (instructionsAlpha <= 0) {
    showInstructions = true;
    instructionsAlpha = 255;
  }
  
  // Nueva funcionalidad para alternar respiración
  if (key == '4') {
    isBreathing = !isBreathing;
  }
}
