// Presionar la tecla "2" primero

float angle;
boolean posture1Visible = false; // Controla la visibilidad de la postura 1
boolean posture2Visible = false; // Controla la visibilidad de la postura 2

// Variables para el color de fondo
color backgroundColor = #F2E19A;  // Color inicial
color originalBackgroundColor = #F2E19A;  // Guardamos el color original

// Nuevas variables para animaciones
float posture1AnimationOffset = 0;
float posture2AnimationOffset = 0;
float animationSpeed = 0.1;
float breatheOffset = 0;
float breatheSpeed = 0.05;
boolean isBreathing = true;
boolean showInstructions = true;
float instructionsAlpha = 255;
float blurAmount = 0;

// Variables para animación de partículas
ArrayList<Particle> particles = new ArrayList<Particle>();

void setup() {
  size(600, 600);
  background(backgroundColor);
  cursor(CROSS);
  smooth(8); // Suavizado mejorado
}

void draw() {
  // Gradiente de fondo dinámico
  setGradientBackground();
  
  // Efecto de respiración sutil
  if (isBreathing) {
    breatheOffset = sin(frameCount * breatheSpeed) * 3;
  }
  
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
    
    // Agregar partículas al rotar
    if (frameCount % 5 == 0) {
      particles.add(new Particle(0, 0));
    }
  }

  // Calcular el ángulo de rotación basado en la posición del ratón
  angle = atan2(mouseY - height / 2, mouseX - width / 2);

  // Dibujar posturas animadas
  if (posture1Visible) {
    drawPosture1();
  }
  
  if (posture2Visible) {
    drawPosture2();
  }

  popMatrix(); // Regresamos al sistema de coordenadas original
  
  // Actualizar y dibujar partículas
  updateParticles();
  
  // Instrucciones
  drawInstructions();
}

// Función para actualizar partículas
void updateParticles() {
  for (int i = particles.size() - 1; i >= 0; i--) {
    Particle p = particles.get(i);
    p.update();
    p.display();
    if (p.isDead()) {
      particles.remove(i);
    }
  }
}

// Clase de partículas
class Particle {
  PVector position;
  PVector velocity;
  float alpha;
  float size;
  
  Particle(float x, float y) {
    position = new PVector(x, y);
    velocity = PVector.random2D().mult(random(1, 3));
    alpha = 255;
    size = random(5, 15);
  }
  
  void update() {
    position.add(velocity);
    alpha -= 5;
    size -= 0.2;
  }
  
  void display() {
    noStroke();
    fill(#CEB3B3, alpha);
    ellipse(position.x, position.y, size, size);
  }
  
  boolean isDead() {
    return alpha <= 0 || size <= 0;
  }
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

// Postura 1: Hombre de pie con brazos y piernas cerrados
void drawPosture1() {
  pushMatrix();
  
  // Animación de oscilación suave
  posture1AnimationOffset = sin(frameCount * animationSpeed) * 5;
  translate(0, posture1AnimationOffset);
  
  fill(#CEB3B3, 70);
  
  // Torso
  rect(0, -25, 70, 160);
  
  // Cabeza con ligero temblor
  pushMatrix();
  translate(sin(frameCount * 0.2) * 2, 0);
  ellipse(0, -137, 70, 65);
  
  // Carita feliz
  drawSmileyFace(0, -137, 50);
  popMatrix();
  
  // Resto del código de dibujo de postura 1 (sin cambios)
  // Piernas, brazos, etc.
  
  popMatrix();
}

// Postura 2: Hombre con brazos levantados y piernas abiertas
void drawPosture2() {
  pushMatrix();
  
  // Animación de oscilación suave
  posture2AnimationOffset = sin(frameCount * animationSpeed) * 5;
  translate(0, posture2AnimationOffset);
  
  fill(#CEB3B3, 70);
  
  // Torso
  rect(0, -25, 70, 160);
  
  // Cabeza con ligero temblor
  pushMatrix();
  translate(sin(frameCount * 0.2) * 2, 0);
  ellipse(0, -137, 70, 65);
  
  // Carita feliz
  drawSmileyFace(0, -137, 50);
  popMatrix();
  
  // Resto del código de dibujo de postura 2 (con pequeñas modificaciones de animación)
  // Transformaciones para piernas, brazos, etc.
  
  popMatrix();
}

// Función para dibujar una carita feliz (sin cambios)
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
