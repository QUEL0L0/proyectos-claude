// Juego de Matemáticas y Memoria por Niveles
// Al perder se vuelve a empezar
// Con niveles aleatorios

// Variables globales
int nivel = 1;
int puntuacion = 0;
ArrayList<Operacion> secuencia = new ArrayList<Operacion>();
int pasoActual = 0;
boolean mostrandoSecuencia = false;
boolean respondiendo = false;
boolean gameOver = false;
boolean inicioJuego = true;

// Variables de tiempo
int tiempoInicio;
int duracionPresentacion = 2000; // 2 segundos para mostrar cada operación
int tiempoRespuesta;
int tiempoMaximoRespuesta = 10000; // 10 segundos en nivel 1

// Componentes de la UI
Button botonComenzar;
TextField campoRespuesta;
Button botonVerificar;

void setup() {
  size(600, 500);
  textAlign(CENTER, CENTER);
  colorMode(RGB);
  smooth();
  
  // Crear botones
  botonComenzar = new Button(width/2, height - 80, 200, 50, "COMENZAR JUEGO");
  campoRespuesta = new TextField(width/2, height - 120, 100, 40);
  botonVerificar = new Button(width/2, height - 60, 150, 40, "VERIFICAR");
}

void draw() {
  // Fondo
  background(240, 248, 255);
  
  // Dibujar encabezado
  fill(50, 50, 150);
  textSize(28);
  text("JUEGO DE MATEMÁTICAS Y MEMORIA", width/2, 40);
  
  // Mostrar nivel y puntuación
  fill(60, 60, 60);
  textSize(18);
  text("Nivel: " + nivel, 80, 80);
  text("Puntuación: " + puntuacion, width - 100, 80);
  
  // Dibujar barra de tiempo si estamos respondiendo
  if (respondiendo) {
    float tiempoRestante = map(millis() - tiempoRespuesta, 0, tiempoMaximoRespuesta - (nivel * 500), width - 80, 0);
    tiempoRestante = constrain(tiempoRestante, 0, width - 80);
    
    noStroke();
    fill(200, 200, 200);
    rect(40, 100, width - 80, 15, 7);
    
    if (tiempoRestante > (width - 80) * 0.2) {
      fill(76, 175, 80); // Verde
    } else {
      fill(244, 67, 54); // Rojo
    }
    rect(40, 100, tiempoRestante, 15, 7);
    
    // Verificar si se acabó el tiempo
    if (millis() - tiempoRespuesta > tiempoMaximoRespuesta - (nivel * 500)) {
      finDelJuego("¡TIEMPO AGOTADO!");
    }
  }
  
  // Pantalla de inicio del juego
  if (inicioJuego) {
    fill(50, 50, 150);
    textSize(22);
    text("¡BIENVENIDO AL JUEGO DE MATEMÁTICAS Y MEMORIA!", width/2, height/2 - 100);
    
    fill(60, 60, 60);
    textSize(16);
    text("Instrucciones:", width/2, height/2 - 50);
    text("1. Memoriza la secuencia de operaciones matemáticas", width/2, height/2 - 20);
    text("2. Resuelve las mismas operaciones de memoria", width/2, height/2 + 10);
    text("3. Cada nivel añade una nueva operación", width/2, height/2 + 40);
    text("4. Si fallas, vuelves a empezar", width/2, height/2 + 70);
    
    botonComenzar.display();
  }
  // Mostrar secuencia
  else if (mostrandoSecuencia) {
    int indiceActual = (millis() - tiempoInicio) / duracionPresentacion;
    
    if (indiceActual < secuencia.size()) {
      Operacion op = secuencia.get(indiceActual);
      
      fill(50, 50, 150);
      textSize(20);
      text("MEMORIZA LA SECUENCIA", width/2, 150);
      
      fill(0);
      textSize(32);
      text(op.num1 + " " + op.operador + " " + op.num2 + " = " + op.resultado, width/2, height/2);
      
      // Mostrar progreso
      fill(60, 60, 60);
      textSize(16);
      text("Operación " + (indiceActual + 1) + " de " + secuencia.size(), width/2, height/2 + 60);
    } else {
      // Terminar de mostrar la secuencia
      mostrandoSecuencia = false;
      respondiendo = true;
      pasoActual = 0;
      tiempoRespuesta = millis();
    }
  }
  // Modo de respuesta
  else if (respondiendo) {
    Operacion op = secuencia.get(pasoActual);
    
    fill(50, 50, 150);
    textSize(20);
    text("RESUELVE LA OPERACIÓN", width/2, 150);
    
    fill(0);
    textSize(32);
    text(op.num1 + " " + op.operador + " " + op.num2 + " = ?", width/2, height/2 - 30);
    
    // Mostrar progreso
    fill(60, 60, 60);
    textSize(16);
    text("Operación " + (pasoActual + 1) + " de " + secuencia.size(), width/2, height/2 + 60);
    
    // Mostrar campo de respuesta y botón
    campoRespuesta.display();
    botonVerificar.display();
  }
  // Pantalla de fin de juego
  else if (gameOver) {
    fill(244, 67, 54); // Rojo
    textSize(28);
    text("¡JUEGO TERMINADO!", width/2, 150);
    
    // Mensaje de error
    fill(60, 60, 60);
    textSize(18);
    text("Último resultado: " + secuencia.get(pasoActual).num1 + " " + 
         secuencia.get(pasoActual).operador + " " + secuencia.get(pasoActual).num2 + 
         " = " + secuencia.get(pasoActual).resultado, width/2, height/2 - 30);
    
    // Estadísticas finales
    textSize(16);
    text("Nivel alcanzado: " + nivel, width/2, height/2 + 20);
    text("Puntuación final: " + puntuacion, width/2, height/2 + 50);
    
    // Botón para reiniciar
    botonComenzar.texto = "JUGAR DE NUEVO";
    botonComenzar.display();
  }
  // Nivel completado
  else {
    fill(76, 175, 80); // Verde
    textSize(28);
    text("¡NIVEL " + (nivel-1) + " COMPLETADO!", width/2, 150);
    
    fill(60, 60, 60);
    textSize(18);
    text("¡Excelente memoria!", width/2, height/2 - 20);
    text("Puntuación actual: " + puntuacion, width/2, height/2 + 20);
    
    // Botón para siguiente nivel
    botonComenzar.texto = "SIGUIENTE NIVEL";
    botonComenzar.display();
  }
}

// Manejar clics del mouse
void mousePressed() {
  if (botonComenzar.isHover() && (inicioJuego || gameOver || !respondiendo)) {
    if (gameOver) {
      // Reiniciar juego
      nivel = 1;
      puntuacion = 0;
    }
    
    inicioJuego = false;
    gameOver = false;
    crearNuevoNivel();
  }
  
  if (botonVerificar.isHover() && respondiendo) {
    verificarRespuesta();
  }
  
  if (campoRespuesta.isHover()) {
    campoRespuesta.selected = true;
  } else {
    campoRespuesta.selected = false;
  }
}

// Manejar entrada de teclado
void keyPressed() {
  if (campoRespuesta.selected && respondiendo) {
    if (key >= '0' && key <= '9') {
      campoRespuesta.agregar(key);
    } else if (key == BACKSPACE) {
      campoRespuesta.eliminar();
    } else if (key == ENTER || key == RETURN) {
      verificarRespuesta();
    }
  }
}

// Crear un nuevo nivel
void crearNuevoNivel() {
  secuencia.clear();
  pasoActual = 0;
  
  // Generar secuencia con operaciones aleatorias
  for (int i = 0; i < nivel; i++) {
    secuencia.add(generarOperacionAleatoria());
  }
  
  // Iniciar presentación de la secuencia
  mostrandoSecuencia = true;
  tiempoInicio = millis();
}

// Generar una operación matemática aleatoria
Operacion generarOperacionAleatoria() {
  char[] operadores = {'+', '-', '*'};
  
  int num1 = int(random(1, nivel * 5 + 5));
  int num2 = int(random(1, nivel * 2 + 5));
  char operador = operadores[int(random(operadores.length))];
  
  int resultado = 0;
  
  switch(operador) {
    case '+':
      resultado = num1 + num2;
      break;
    case '-':
      // Asegurar que el resultado sea positivo
      if (num1 < num2) {
        int temp = num1;
        num1 = num2;
        num2 = temp;
      }
      resultado = num1 - num2;
      break;
    case '*':
      // Para multiplicación, usar números más pequeños en niveles altos
      if (nivel > 3) {
        num1 = int(random(1, 10));
        num2 = int(random(1, 10));
      } else {
        num1 = int(random(1, 7));
        num2 = int(random(1, 7));
      }
      resultado = num1 * num2;
      break;
  }
  
  return new Operacion(num1, num2, operador, resultado);
}

// Verificar la respuesta del usuario
void verificarRespuesta() {
  if (!respondiendo) return;
  
  if (campoRespuesta.texto.length() == 0) return;
  
  int respuesta = int(campoRespuesta.texto);
  Operacion op = secuencia.get(pasoActual);
  
  if (respuesta == op.resultado) {
    // Respuesta correcta
    puntuacion += 10 * nivel;
    pasoActual++;
    
    // Verificar si hemos completado el nivel
    if (pasoActual >= secuencia.size()) {
      nivel++;
      respondiendo = false;
    } else {
      campoRespuesta.texto = "";
      tiempoRespuesta = millis(); // Reiniciar tiempo para la siguiente pregunta
    }
  } else {
    // Respuesta incorrecta
    finDelJuego("¡RESPUESTA INCORRECTA!");
  }
}

// Terminar el juego
void finDelJuego(String mensaje) {
  respondiendo = false;
  gameOver = true;
}

// Clase para operaciones matemáticas
class Operacion {
  int num1, num2, resultado;
  char operador;
  
  Operacion(int n1, int n2, char op, int res) {
    num1 = n1;
    num2 = n2;
    operador = op;
    resultado = res;
  }
}

// Clase para botones
class Button {
  float x, y, w, h;
  String texto;
  color colorNormal = color(59, 89, 152);    // Azul Facebook
  color colorHover = color(79, 109, 172);    // Azul claro al hover
  
  Button(float x, float y, float w, float h, String texto) {
    this.x = x - w/2;  // Centrar en x
    this.y = y - h/2;  // Centrar en y
    this.w = w;
    this.h = h;
    this.texto = texto;
  }
  
  void display() {
    if (isHover()) {
      fill(colorHover);
    } else {
      fill(colorNormal);
    }
    
    // Botón con bordes redondeados
    rectMode(CORNER);
    noStroke();
    rect(x, y, w, h, 7);
    
    // Texto del botón
    fill(255);
    textSize(16);
    text(texto, x + w/2, y + h/2);
  }
  
  boolean isHover() {
    return mouseX >= x && mouseX <= x + w && 
           mouseY >= y && mouseY <= y + h;
  }
}

// Clase para campo de texto
class TextField {
  float x, y, w, h;
  String texto = "";
  boolean selected = false;
  
  TextField(float x, float y, float w, float h) {
    this.x = x - w/2;  // Centrar en x
    this.y = y - h/2;  // Centrar en y
    this.w = w;
    this.h = h;
  }
  
  void display() {
    // Fondo del campo
    rectMode(CORNER);
    stroke(200);
    strokeWeight(1);
    
    if (selected) {
      fill(255);
      strokeWeight(2);
      stroke(59, 89, 152);
    } else {
      fill(245);
    }
    
    rect(x, y, w, h, 5);
    
    // Texto dentro del campo
    fill(0);
    textSize(20);
    text(texto, x + w/2, y + h/2);
    
    // Cursor intermitente cuando está seleccionado
    if (selected && (millis() % 1000) < 500) {
      stroke(0);
      strokeWeight(1);
      float posX = x + w/2 + textWidth(texto)/2 + 2;
      line(posX, y + 10, posX, y + h - 10);
    }
  }
  
  boolean isHover() {
    return mouseX >= x && mouseX <= x + w && 
           mouseY >= y && mouseY <= y + h;
  }
  
  void agregar(char c) {
    if (texto.length() < 6) {  // Limitar longitud
      texto = texto + c;
    }
  }
  
  void eliminar() {
    if (texto.length() > 0) {
      texto = texto.substring(0, texto.length() - 1);
    }
  }
}
