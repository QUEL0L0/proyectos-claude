float angle;
boolean posture1Visible = false; 
boolean posture2Visible = false; 

// Variables para el color de fondo
color backgroundColor = #F2E19A;  // Color inicial
color originalBackgroundColor = #F2E19A;  // Guardamos el color original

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

  // Limpiar fondo con el color actual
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

// Función para dibujar una carita feliz (resto del código anterior)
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
  
  // Control de posturas (código anterior)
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

// Resto de las funciones drawPosture1() y drawPosture2() quedan igual al código original
