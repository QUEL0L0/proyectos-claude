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

// Postura 1: Hombre de pie con brazos y piernas cerrados
void drawPosture1() {
  pushMatrix();
  fill(#CEB3B3, posture1Alpha);
  
  // Torso
  rect(0, -25, 70, 160);
  
  // Cabeza
  ellipse(0, -137, 70, 65);
  
  // Carita feliz
  drawSmileyFace(0, -137, 50);
  
  // Piernas
  fill(#CEB3B3, posture1Alpha);
  rect(-17, 101, 33, 95); // Izquierda
  rect(17, 101, 33, 95); // Derecha
  
  // Pierna de rodilla para abajo
  fill(#CEB3B3, posture1Alpha);
  rect(-15, 190, 31, 83); // Izquierda
  rect(15, 190, 31, 83); // Derecha
  
  // Pies
  fill(#CEB3B3, posture1Alpha);
  quad(-29, 230, -31, 250, 4, 250, -14, 228);
  quad(5, 230, 8, 250, 48, 250, 30, 228);
  
  // Hombros, brazos y manos
  fill(#CEB3B3, posture1Alpha);
  rect(55, -90, 45, 26); // Hombro derecho
  rect(-55, -90, -45, 26); // Hombro izquierdo
  rect(120, -89, 84, 25); // Brazo derecho
  rect(-120, -89, 84, 25); // Brazo izquierdo 
  quad(160, -102, 160, -77, 195, -81, 200, -104); // Mano derecha
  quad(-160, -102, -160, -77, -195, -81, -200, -104); // Mano izquierda
  
  popMatrix();
}

// Postura 2: Hombre con brazos levantados y piernas abiertas
void drawPosture2() {
  pushMatrix();
  fill(#CEB3B3, posture2Alpha);
  
  // Torso
  rect(0, -25, 70, 160);
  
  // Cabeza
  ellipse(0, -137, 70, 65);
  
  // Carita feliz
  drawSmileyFace(0, -137, 50);
  
  // Transformaciones para pierna izquierda inclinada
  pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(30));
  rectMode(CENTER);
  
  fill(#CEB3B3, posture2Alpha/2);
  rect(10, 100, 35, 100); // Pierna izquierda inclinada
  popMatrix();
  
  // Transformaciones para pierna de rodilla para abajo1 izquierda inclinada
  pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(20));
  rectMode(CENTER);
  
  fill(#CEB3B3, posture2Alpha/2);
  rect(-15, 190, 35, 80); // Pierna de rodilla para abajo izquierda inclinada
  popMatrix();
  
  // Transformaciones para pierna derecha inclinada
  pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(-30));
  rectMode(CENTER);
  
  fill(#CEB3B3, posture2Alpha/2);
  rect(-10, 100, 35, 100); // Pierna derecha inclinada
  popMatrix();
  
  // Transformaciones para pierna de rodilla para abajo derecha inclinada
  pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(-20));
  rectMode(CENTER);
  
  fill(#CEB3B3, posture2Alpha/2);
  rect(15, 190, 35, 80); // Pierna de rodilla para abajo derecha inclinada
  popMatrix();
  
   // Transformaciones para pie derecho inclinado
  pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(-20));
  rectMode(CENTER);
  
  fill(#CEB3B3, posture2Alpha/2);
  rect(19, 240, 50, 20); // Pie derecho inclinado
  popMatrix();
  
   // Transformaciones para pie izquierdo inclinado
  pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(20));
  rectMode(CENTER);
  
  fill(#CEB3B3, posture2Alpha/2);
  rect(-19, 240, 50, 20); // Pie izquierdo inclinado
  popMatrix();
  
  // Transformaciones para Brazo derecho inclinado
   pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(70));
  rectMode(CENTER);
  
  fill(#CEB3B3, posture2Alpha/2);
  rect(-85, -115, 20, 140); // Brazo derecho inclinado
  popMatrix();
  
  // Transformaciones para Brazo izquierdo inclinado
   pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(-70));
  rectMode(CENTER);
  
  fill(#CEB3B3, posture2Alpha/2);
  rect(85, -115, 20, 140); // Brazo izquierdo inclinado
  popMatrix();
  
  // Transformaciones para Mano izquierda inclinada
   pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(-60));
  rectMode(CENTER);
  
  fill(#CEB3B3, posture2Alpha/2);
  rect(50, -220, 20, 45); // Mano izquierda inclinada
  popMatrix();
  
  // Transformaciones para Mano derecha inclinada
   pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(60));
  rectMode(CENTER);
  
  fill(#CEB3B3, posture2Alpha/2);
  rect(-50, -220, 20, 45); // Mano derecha inclinada
  popMatrix();
  
  popMatrix();
}

// Función para dibujar una carita feliz
void drawSmileyFace(float x, float y, float size) {
  pushMatrix();
  translate(x, y);
  
  // Ojos
  fill(0);
  ellipse(-15, -10, 10, 10);  // Ojo izquierdo
  ellipse(15, -10, 10, 10);   // Ojo derecho
  
  // Sonrisa
  noFill();
  stroke(0);
  strokeWeight(3);
  beginShape();
  vertex(-20, 10);
  bezierVertex(-10, 20, 10, 20, 20, 10);
  endShape();

  // Restaurar el peso de línea
  strokeWeight(1);
  popMatrix();
}

void drawInstructions() {
  if (showInstructions && instructionsAlpha > 0) {
    textAlign(CENTER, CENTER);
    textSize(16);
    fill(0, instructionsAlpha);
    
    text("Controles:", width/2, height - 150);
    text("Tecla 1: Postura Cerrada", width/2, height - 130);
    text("Tecla 2: Postura Abierta", width/2, height - 110);
    text("Tecla 3: Alternar Posturas", width/2, height - 90);
    text("B, V, N: Cambiar Color de Fondo", width/2, height - 70);
    text("M: Color Original", width/2, height - 50);
    text("Tecla 4: Alternar Respiración", width/2, height - 30);
    
    instructionsAlpha -= 2;
  }
}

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
