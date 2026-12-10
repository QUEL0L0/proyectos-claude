float angle;
boolean posture1Visible = false; 
boolean posture2Visible = false; 

void setup() {
  size(600, 600);
  background(#F2E19A);
  cursor(CROSS);
}

void draw() {
  // Solo calcular el ángulo cuando se mantiene presionado el ratón
  if (mousePressed) {
    angle = atan2(mouseY - height / 2, mouseX - width / 2);
  }

  // Limpiar fondo
  background(#F2E19A);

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
  fill(#CEB3B3, 70);
  
  // Torso
  rect(0, -25, 70, 160);
  
  // Cabeza
  ellipse(0, -137, 70, 65);
  
  // Carita feliz
  drawSmileyFace(0, -137, 50);
  
  // Piernas
  rect(-17, 101, 33, 95); // Izquierda
  rect(17, 101, 33, 95); // Derecha
  
  // Pierna de rodilla para abajo
  rect(-15, 190, 31, 83); // Izquierda
  rect(15, 190, 31, 83); // Derecha
  
  // Pies
  quad(-29, 230, -31, 250, 4, 250, -14, 228);
  quad(5, 230, 8, 250, 48, 250, 30, 228);
  
  // Hombros, brazos y manos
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
  fill(#CEB3B3, 70);
  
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
  
  fill(#CEB3B3, 50);
  rect(10, 100, 35, 100); // Pierna izquierda inclinada
  popMatrix();
  
  // Transformaciones para pierna de rodilla para abajo1 izquierda inclinada
  pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(20));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(-15, 190, 35, 80); // Pierna de rodilla para abajo izquierda inclinada
  popMatrix();
  
  // Transformaciones para pierna derecha inclinada
  pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(-30));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(-10, 100, 35, 100); // Pierna derecha inclinada
  popMatrix();
  
  // Transformaciones para pierna de rodilla para abajo derecha inclinada
  pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(-20));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(15, 190, 35, 80); // Pierna de rodilla para abajo derecha inclinada
  popMatrix();
  
   // Transformaciones para pie derecho inclinado
  pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(-20));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(19, 240, 50, 20); // Pie derecho inclinado
  popMatrix();
  
   // Transformaciones para pie izquierdo inclinado
  pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(20));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(-19, 240, 50, 20); // Pie izquierdo inclinado
  popMatrix();
  
  // Transformaciones para Brazo derecho inclinado
   pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(70));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(-85, -115, 20, 140); // Brazo derecho inclinado
  popMatrix();
  
  // Transformaciones para Brazo izquierdo inclinado
   pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(-70));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);;
  rect(85, -115, 20, 140); // Brazo izquierdo inclinado
  popMatrix();
  
  // Transformaciones para Mano izquierda inclinada
   pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(-60));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);;
  rect(50, -220, 20, 45); // Mano izquierda inclinada
  popMatrix();
  
  // Transformaciones para Mano derecha inclinada
   pushMatrix();
  translate(0, 0);  // Movemos el origen al centro
  rotate(radians(60));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);;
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
  }
}
