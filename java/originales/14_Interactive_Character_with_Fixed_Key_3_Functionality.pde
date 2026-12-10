// Presionar la tecla "2" primero

float angle;
boolean posture1Visible = false; // Controla la visibilidad de la postura 1
boolean posture2Visible = false; // Controla la visibilidad de la postura 2

// Variables para el color de fondo
color backgroundColor = #F2E19A;  // Color inicial
color originalBackgroundColor = #F2E19A;  // Guardamos el color original

// Nuevas variables para transiciones y efectos
float posture1Alpha = 0;
float posture2Alpha = 0;
float breatheOffset = 0;
float breatheSpeed = 0.05;
boolean isBreathing = true;
boolean showInstructions = true;
float instructionsAlpha = 255;
float blurAmount = 0;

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

// Resto del código permanece igual... [el código de las funciones drawPosture1, drawPosture2, etc.]

// Detectar teclas presionadas para cambiar fondo y posturas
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
    posture1Visible = !posture1Visible;
    posture2Visible = !posture2Visible;
  }
}
