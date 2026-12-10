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

// El resto del código (drawPosture1, drawPosture2, keyPressed) permanece igual
void drawPosture1() {
  pushMatrix();
  fill(#CEB3B3, 70);
  
  // Torso
  rect(0, -25, 70, 160);
  
  // Cabeza
  ellipse(0, -137, 70, 65);
  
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

void drawPosture2() {
  // El código de drawPosture2 permanece igual al original
  // (se omite por brevedad, pero sería idéntico al código original)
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
