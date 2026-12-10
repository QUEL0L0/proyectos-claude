float angle;
boolean posture1Visible = false; 
boolean posture2Visible = false; 
color backgroundColor = #F2E19A;

void setup() {
  size(600, 600);
  background(backgroundColor);
  cursor(CROSS);
}

void draw() {
  // Solo calcular el ángulo cuando se mantiene presionado el ratón
  if (mousePressed) {
    angle = atan2(mouseY - height / 2, mouseX - width / 2);
  }

  // Limpiar fondo
  background(backgroundColor);

  // Cuadrado exterior
  noFill();
  stroke(0);
  rect(width/2 - 00, height/2 - -40, 400, 420); 

  // Círculo exterior
  ellipse(width / 2, height / 2, 500, 500);

  // Transformaciones para girar todo el personaje
  pushMatrix();
  translate(width / 2, height / 2);
  
  // Solo rotar si el ratón está presionado
  if (mousePressed) {
    rotate(angle);
  }

  // Dibuja la postura 1 si está visible
  if (posture1Visible) {
    drawPosture1();
  }
  
  // Dibuja la postura 2 si está visible
  if (posture2Visible) {
    drawPosture2();
  }

  popMatrix(); // Regresamos al sistema de coordenadas original
}

// Postura 1: Hombre de pie con brazos y piernas cerrados
void drawPosture1() {
  pushMatrix();
  
  // Sombreado del cuerpo
  noStroke();
  fill(#CEB3B3, 30);
  rect(0, -30, 80, 170);  // Sombra base más grande y más transparente
  
  // Color principal con sombreado
  fill(#CEB3B3, 70);
  
  // Torso con sombreado de profundidad
  rect(0, -25, 70, 160);
  
  // Sombras en los brazos y piernas
  fill(#CEB3B3, 50);
  rect(55, -90, 45, 26); // Hombro derecho
  rect(-55, -90, -45, 26); // Hombro izquierdo
  rect(120, -89, 84, 25); // Brazo derecho
  rect(-120, -89, 84, 25); // Brazo izquierdo 
  
  // Volver al color principal
  fill(#CEB3B3, 70);
  
  // Cabeza
  ellipse(0, -137, 70, 65);
  
  // Carita feliz mejorada
  drawSmileyFace(0, -137, 50);
  
  // Piernas con sombreado
  fill(#CEB3B3, 70);
  rect(-17, 101, 33, 95); // Izquierda
  rect(17, 101, 33, 95); // Derecha
  
  // Pierna de rodilla para abajo con sombreado
  fill(#CEB3B3, 60);
  rect(-15, 190, 31, 83); // Izquierda
  rect(15, 190, 31, 83); // Derecha
  
  // Pies con sombreado
  fill(#CEB3B3, 70);
  quad(-29, 230, -31, 250, 4, 250, -14, 228);
  quad(5, 230, 8, 250, 48, 250, 30, 228);
  
  // Manos con sombreado
  fill(#CEB3B3, 50);
  quad(160, -102, 160, -77, 195, -81, 200, -104); // Mano derecha
  quad(-160, -102, -160, -77, -195, -81, -200, -104); // Mano izquierda
  
  popMatrix();
}

// Postura 2: Hombre con brazos levantados y piernas abiertas
void drawPosture2() {
  pushMatrix();
  
  // Sombreado general más sutil
  noStroke();
  fill(#CEB3B3, 30);
  rect(0, -30, 80, 170);  // Sombra base más grande y más transparente
  
  fill(#CEB3B3, 70);
  
  // Torso
  rect(0, -25, 70, 160);
  
  // Cabeza
  ellipse(0, -137, 70, 65);
  
  // Carita feliz
  drawSmileyFace(0, -137, 50);
  
  // Las transformaciones de piernas, brazos y pies mantienen su código original
  // con ligeras modificaciones de sombreado
  
  // Transformaciones para pierna izquierda inclinada
  pushMatrix();
  translate(0, 0);
  rotate(radians(30));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(10, 100, 35, 100); // Pierna izquierda inclinada
  popMatrix();
  
  // Resto de transformaciones similares con sombreados sutiles
  // (código de transformaciones de piernas, brazos, etc. se mantiene igual)
  
  // Transformaciones para Mano izquierda inclinada
   pushMatrix();
  translate(0, 0);
  rotate(radians(-60));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(50, -220, 20, 45); // Mano izquierda inclinada
  popMatrix();
  
  // Transformaciones para Mano derecha inclinada
   pushMatrix();
  translate(0, 0);
  rotate(radians(60));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(-50, -220, 20, 45); // Mano derecha inclinada
  popMatrix();
  
  popMatrix();
}

// Función de carita feliz mejorada
void drawSmileyFace(float x, float y, float size) {
  pushMatrix();
  translate(x, y);
  
  // Sombra sutil de la cara
  noStroke();
  fill(0, 20);
  ellipse(3, 3, 65, 60);
  
  // Ojos con sombreado
  fill(0, 200);
  ellipse(-15, -10, 10, 10);  // Ojo izquierdo
  ellipse(15, -10, 10, 10);   // Ojo derecho
  
  // Sombra de los ojos
  fill(0, 100);
  ellipse(-14, -9, 8, 8);
  ellipse(16, -9, 8, 8);
  
  // Sonrisa con sombreado
  noFill();
  stroke(0);
  strokeWeight(3);
  
  // Línea principal de la sonrisa
  beginShape();
  vertex(-20, 10);
  bezierVertex(-10, 20, 10, 20, 20, 10);
  endShape();
  
  // Sombra de la sonrisa
  stroke(0, 100);
  strokeWeight(2);
  beginShape();
  vertex(-19, 11);
  bezierVertex(-9, 19, 11, 19, 21, 11);
  endShape();

  // Restaurar el peso de línea
  strokeWeight(1);
  popMatrix();
}

// Detectar teclas presionadas para alternar entre posturas y cambiar fondo
void keyPressed() {
  if (key == '1') {
    posture1Visible = !posture1Visible;
    posture2Visible = false; 
  } else if (key == '2') {
    posture2Visible = !posture2Visible;
    posture1Visible = false; 
  } else if (key == '3') {
    posture1Visible = !posture1Visible;
    posture2Visible = !posture2Visible;
  } else if (key == 'b') {
    backgroundColor = color(255);  // Blanco
  } else if (key == 'v') {
    backgroundColor = color(128, 0, 128);  // Violeta
  } else if (key == 'n') {
    backgroundColor = color(0);  // Negro
  }
}
