float angle;
boolean posture1Visible = false;
boolean posture2Visible = false;

color backgroundColor = #F2E19A;
color originalBackgroundColor = #F2E19A;

// Nuevas variables para transiciones y efectos
float posture1Alpha = 0;
float posture2Alpha = 0;
float breatheOffset = 0;
float breatheSpeed = 0.05;
boolean isBreathing = true;
boolean showInstructions = true;
float instructionsAlpha = 255;
float blurAmount = 0;
float shadowOffset = 0;

void setup() {
  size(600, 600);
  background(backgroundColor);
  cursor(CROSS);
  smooth(8); // Suavizado mejorado
}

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
  
  // Rotación con desenfoque
  if (mousePressed) {
    rotate(angle);
    filter(BLUR, blurAmount);
  }
  
  // Dibujar posturas con transición suave
  drawSmoothPostures();
  
  popMatrix();
  
  // Instrucciones
  drawInstructions();
}

void setGradientBackground() {
  for (int y = 0; y < height; y++) {
    float inter = map(y, 0, height, 0, 1);
    color c = lerpColor(backgroundColor, color(#8A4FFF), inter);
    stroke(c);
    line(0, y, width, y);
  }
}

void drawFrameWithShadow() {
  // Sombra suave
  noStroke();
  fill(0, 20);
  ellipse(width/2 + 5, height/2 + 10, 520, 520);
  
  // Cuadrado y círculo exterior
  noFill();
  stroke(0);
  rect(width/2 - 00, height/2 - -40, 400, 420); 
  ellipse(width / 2, height / 2, 500, 500);
}

void drawSmoothPostures() {
  // Transición suave entre posturas
  if (posture1Visible) {
    posture1Alpha = min(posture1Alpha + 15, 255);
    posture2Alpha = max(posture2Alpha - 15, 0);
  } else if (posture2Visible) {
    posture2Alpha = min(posture2Alpha + 15, 255);
    posture1Alpha = max(posture1Alpha - 15, 0);
  } else {
    posture1Alpha = max(posture1Alpha - 15, 0);
    posture2Alpha = max(posture2Alpha - 15, 0);
  }
  
  // Dibujar con opacidad
  if (posture1Alpha > 0) {
    drawPosture1(posture1Alpha);
  }
  
  if (posture2Alpha > 0) {
    drawPosture2(posture2Alpha);
  }
}

void drawPosture1(float alpha) {
  pushMatrix();
  fill(#CEB3B3, alpha);
  
  // Código anterior de drawPosture1, agregando el parámetro alpha
  rect(0, -25, 70, 160);
  ellipse(0, -137, 70, 65);
  drawSmileyFace(0, -137, 50);
  
  // Resto del código similar, usando fill(#CEB3B3, alpha)
  
  popMatrix();
}

void drawPosture2(float alpha) {
  pushMatrix();
  fill(#CEB3B3, alpha);
  
  // Similar a drawPosture2, usando el parámetro alpha
  rect(0, -25, 70, 160);
  ellipse(0, -137, 70, 65);
  
  // Resto de transformaciones como en el código original
  
  popMatrix();
}

void drawInstructions() {
  if (showInstructions && instructionsAlpha > 0) {
    textAlign(CENTER, CENTER);
    textSize(16);
    fill(0, instructionsAlpha);
    
    text("Controles:", width/2, height - 120);
    text("Tecla 1: Postura Cerrada", width/2, height - 100);
    text("Tecla 2: Postura Abierta", width/2, height - 80);
    text("Tecla 3: Alternar Posturas", width/2, height - 60);
    text("B, V, N: Cambiar Color de Fondo", width/2, height - 40);
    text("M: Color Original", width/2, height - 20);
    
    instructionsAlpha -= 2;
  }
}

void keyPressed() {
  // Resto del código original de keyPressed
  
  // Reiniciar instrucciones al presionar cualquier tecla
  if (instructionsAlpha <= 0) {
    showInstructions = true;
    instructionsAlpha = 255;
  }
  
  if (key == '4') {
    isBreathing = !isBreathing;
  }
}

// Mantener la función drawSmileyFace original
