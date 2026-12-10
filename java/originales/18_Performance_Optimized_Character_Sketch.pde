float angle;
boolean posture1Visible = false;
boolean posture2Visible = false;

color backgroundColor = #F2E19A;
color originalBackgroundColor = #F2E19A;

float posture1Alpha = 0;
float posture2Alpha = 0;
float breatheOffset = 0;

void setup() {
  size(600, 600);
  frameRate(60);  // Establecer FPS máximo
  smooth(4);      // Reducir nivel de suavizado
  background(backgroundColor);
  cursor(CROSS);
}

void draw() {
  // Gradiente de fondo más simple
  background(lerpColor(backgroundColor, #8A4FFF, 0.2));
  
  // Efecto de respiración optimizado
  breatheOffset = sin(frameCount * 0.05) * 3;
  
  // Cuadrado y círculo exterior simplificados
  noFill();
  stroke(0);
  rect(width/2 - 0, height/2 - -40, 400, 420); 
  ellipse(width / 2, height / 2, 500, 500);

  // Transformaciones para girar todo el personaje
  pushMatrix();
  translate(width / 2, height / 2 + breatheOffset);
  
  // Rotación
  angle = atan2(mouseY - height / 2, mouseX - width / 2);
  if (mousePressed) {
    rotate(angle);
  }

  // Dibujar posturas
  drawPostures();

  popMatrix();
}

void drawPostures() {
  // Transición de opacidad más rápida
  if (posture1Visible) posture1Alpha = min(posture1Alpha + 30, 255);
  if (posture2Visible) posture2Alpha = min(posture2Alpha + 30, 255);
  
  if (posture1Alpha > 0) drawPosture1();
  if (posture2Alpha > 0) drawPosture2();
}

// Las funciones drawPosture1 y drawPosture2 permanecen igual
// ... (incluyendo drawSmileyFace y otras funciones del código original)

void keyPressed() {
  if (key == 'b') backgroundColor = color(255);
  if (key == 'v') backgroundColor = color(#8A4FFF);
  if (key == 'n') backgroundColor = color(0);
  if (key == 'm') backgroundColor = originalBackgroundColor;

  if (key == '1') {
    posture1Visible = !posture1Visible;
    posture2Visible = false;
  }
  if (key == '2') {
    posture2Visible = !posture2Visible;
    posture1Visible = false;
  }
  if (key == '3') {
    posture1Visible = true;
    posture2Visible = true;
  }
}
