void draw() {
  // Efecto de respiración sutil
  if (isBreathing) {
    breatheOffset = sin(frameCount * breatheSpeed) * 3;
  }
  
  // Gradiente de fondo dinámico
  setGradientBackground();
  
  // Desdibujar ligeramente al rotar
  blurAmount = map(abs(angle), 0, PI, 0, 10);
  
  // Cuadrado y círculo exterior con efecto de sombra
  drawFrameWithShadow();

  // Transformaciones para girar todo el personaje
  pushMatrix();
  translate(width / 2, height / 2 + breatheOffset);
  
  // Solo rotar si el ratón está presionado
  if (mousePressed) {
    rotate(angle);
    filter(BLUR, blurAmount);
  }

  // Dibujar posturas con transición suave
  drawSmoothPostures();

  popMatrix(); // Regresamos al sistema de coordenadas original
  
  // Instrucciones
  drawInstructions();
}
