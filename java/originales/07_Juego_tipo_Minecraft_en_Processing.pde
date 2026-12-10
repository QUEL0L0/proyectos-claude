// Juego tipo Minecraft en Processing
// Características:
// - Mundo 3D de bloques
// - Colocación y eliminación de bloques
// - Diferentes tipos de bloques
// - Generación de terreno procedural
// - Movimiento con WASD y ratón

// Configuración del mundo
final int CHUNK_SIZE = 16;
final int WORLD_WIDTH = 4;  // En chunks
final int WORLD_HEIGHT = 2; // En chunks
final int WORLD_DEPTH = 4;  // En chunks
final float BLOCK_SIZE = 50;

// Tipos de bloques
final int AIR = 0;
final int GRASS = 1;
final int DIRT = 2;
final int STONE = 3;
final int WOOD = 4;
final int LEAVES = 5;
final int WATER = 6;
final int SAND = 7;

// Variables para el mundo
int[][][] world;
PImage[] textures;

// Variables para el jugador
PVector position;
PVector rotation;
float moveSpeed = 5.0;
float sensibility = 0.01;
boolean[] keys = new boolean[256];

// Variables para la selección de bloques
int selectedBlock = GRASS;
int[] inventory = {GRASS, DIRT, STONE, WOOD, LEAVES, WATER, SAND};
int blockInHand = 0;

// Variables para el mouse
boolean isDragging = false;
PVector lastMouse = new PVector(0, 0);
int lastPlaceTime = 0;
int placeDelay = 200; // milisegundos

void setup() {
  size(1024, 768, P3D);
  noCursor();
  
  // Inicializar el mundo
  world = new int[WORLD_WIDTH * CHUNK_SIZE][WORLD_HEIGHT * CHUNK_SIZE][WORLD_DEPTH * CHUNK_SIZE];
  
  // Cargar texturas
  textures = new PImage[8];
  textures[AIR] = createImage(1, 1, ARGB); // Textura transparente
  textures[GRASS] = loadBlockTexture(color(34, 139, 34));
  textures[DIRT] = loadBlockTexture(color(139, 69, 19));
  textures[STONE] = loadBlockTexture(color(128, 128, 128));
  textures[WOOD] = loadBlockTexture(color(160, 82, 45));
  textures[LEAVES] = loadBlockTexture(color(0, 128, 0));
  textures[WATER] = loadBlockTexture(color(0, 0, 255, 180));
  textures[SAND] = loadBlockTexture(color(237, 201, 175));
  
  // Inicializar posición del jugador
  position = new PVector(WORLD_WIDTH * CHUNK_SIZE * BLOCK_SIZE / 2, 
                          WORLD_HEIGHT * CHUNK_SIZE * BLOCK_SIZE / 2, 
                          WORLD_DEPTH * CHUNK_SIZE * BLOCK_SIZE / 2);
  rotation = new PVector(0, 0);
  
  // Generar el mundo
  generateTerrain();
}

void draw() {
  background(135, 206, 235); // Color del cielo
  
  // Actualizar la cámara
  camera(position.x, position.y, position.z,
         position.x + cos(rotation.y) * cos(rotation.x),
         position.y + sin(rotation.x),
         position.z + sin(rotation.y) * cos(rotation.x),
         0, 1, 0);
  
  // Manejar la entrada del usuario
  handleInput();
  
  // Renderizar el mundo
  renderWorld();
  
  // Dibujar la cruz del centro
  hint(DISABLE_DEPTH_TEST);
  camera();
  noLights();
  stroke(255);
  strokeWeight(2);
  line(width/2 - 10, height/2, width/2 + 10, height/2);
  line(width/2, height/2 - 10, width/2, height/2 + 10);
  
  // Mostrar el bloque seleccionado
  fill(0, 150);
  noStroke();
  rect(10, height - 60, 250, 50);
  
  fill(255);
  textSize(16);
  text("Bloque seleccionado: " + getBlockName(selectedBlock), 20, height - 30);
  
  // Dibujar "hotbar" de inventario
  drawInventory();
  
  hint(ENABLE_DEPTH_TEST);
}

void handleInput() {
  // Movimiento con WASD
  PVector direction = new PVector(0, 0, 0);
  
  if (keys['W'] || keys['w']) {
    direction.x += cos(rotation.y);
    direction.z += sin(rotation.y);
  }
  if (keys['S'] || keys['s']) {
    direction.x -= cos(rotation.y);
    direction.z -= sin(rotation.y);
  }
  if (keys['A'] || keys['a']) {
    direction.x += cos(rotation.y - PI/2);
    direction.z += sin(rotation.y - PI/2);
  }
  if (keys['D'] || keys['d']) {
    direction.x += cos(rotation.y + PI/2);
    direction.z += sin(rotation.y + PI/2);
  }
  if (keys[' ']) { // Espacio para subir
    direction.y -= 1;
  }
  if (keys['c'] || keys['C']) { // C para bajar
    direction.y += 1;
  }
  
  // Normalizar y aplicar velocidad
  if (direction.mag() > 0) {
    direction.normalize();
    direction.mult(moveSpeed);
    position.add(direction);
  }
  
  // Verificar colisiones (simplificado)
  // En una versión completa, aquí habría código para colisiones con bloques
}

void renderWorld() {
  // Configuración de iluminación
  directionalLight(255, 255, 230, 0.5, -1, 0.5);
  ambientLight(80, 80, 80);
  
  // Rango de renderizado (para optimización)
  int renderDistance = 8;
  int playerBlockX = floor(position.x / BLOCK_SIZE);
  int playerBlockY = floor(position.y / BLOCK_SIZE);
  int playerBlockZ = floor(position.z / BLOCK_SIZE);
  
  // Calcular los bloques visibles
  for (int x = max(0, playerBlockX - renderDistance); x < min(WORLD_WIDTH * CHUNK_SIZE, playerBlockX + renderDistance); x++) {
    for (int z = max(0, playerBlockZ - renderDistance); z < min(WORLD_DEPTH * CHUNK_SIZE, playerBlockZ + renderDistance); z++) {
      for (int y = max(0, playerBlockY - renderDistance); y < min(WORLD_HEIGHT * CHUNK_SIZE, playerBlockY + renderDistance); y++) {
        // Solo renderizar bloques no-aire
        if (world[x][y][z] != AIR) {
          // Verificar si el bloque está expuesto (tiene aire adyacente)
          boolean exposed = isExposed(x, y, z);
          
          if (exposed) {
            pushMatrix();
            translate(x * BLOCK_SIZE, y * BLOCK_SIZE, z * BLOCK_SIZE);
            renderBlock(world[x][y][z]);
            popMatrix();
          }
        }
      }
    }
  }
  
  // Calcular el bloque que está mirando el jugador
  raycast();
}

boolean isExposed(int x, int y, int z) {
  // Verificar si algún bloque adyacente es aire
  if (x > 0 && world[x-1][y][z] == AIR) return true;
  if (x < WORLD_WIDTH * CHUNK_SIZE - 1 && world[x+1][y][z] == AIR) return true;
  if (y > 0 && world[x][y-1][z] == AIR) return true;
  if (y < WORLD_HEIGHT * CHUNK_SIZE - 1 && world[x][y+1][z] == AIR) return true;
  if (z > 0 && world[x][y][z-1] == AIR) return true;
  if (z < WORLD_DEPTH * CHUNK_SIZE - 1 && world[x][y][z+1] == AIR) return true;
  
  return false;
}

void renderBlock(int type) {
  if (type == AIR) return;
  
  noStroke();
  
  // Dibujar cada cara del cubo con la textura correspondiente
  beginShape(QUADS);
  texture(textures[type]);
  
  // Cara frontal
  vertex(0, 0, BLOCK_SIZE, 0, 0);
  vertex(BLOCK_SIZE, 0, BLOCK_SIZE, 1, 0);
  vertex(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE, 1, 1);
  vertex(0, BLOCK_SIZE, BLOCK_SIZE, 0, 1);

  // Cara trasera
  vertex(BLOCK_SIZE, 0, 0, 0, 0);
  vertex(0, 0, 0, 1, 0);
  vertex(0, BLOCK_SIZE, 0, 1, 1);
  vertex(BLOCK_SIZE, BLOCK_SIZE, 0, 0, 1);

  // Cara derecha
  vertex(BLOCK_SIZE, 0, BLOCK_SIZE, 0, 0);
  vertex(BLOCK_SIZE, 0, 0, 1, 0);
  vertex(BLOCK_SIZE, BLOCK_SIZE, 0, 1, 1);
  vertex(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE, 0, 1);

  // Cara izquierda
  vertex(0, 0, 0, 0, 0);
  vertex(0, 0, BLOCK_SIZE, 1, 0);
  vertex(0, BLOCK_SIZE, BLOCK_SIZE, 1, 1);
  vertex(0, BLOCK_SIZE, 0, 0, 1);

  // Cara superior
  vertex(0, 0, 0, 0, 0);
  vertex(BLOCK_SIZE, 0, 0, 1, 0);
  vertex(BLOCK_SIZE, 0, BLOCK_SIZE, 1, 1);
  vertex(0, 0, BLOCK_SIZE, 0, 1);

  // Cara inferior
  vertex(0, BLOCK_SIZE, BLOCK_SIZE, 0, 0);
  vertex(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE, 1, 0);
  vertex(BLOCK_SIZE, BLOCK_SIZE, 0, 1, 1);
  vertex(0, BLOCK_SIZE, 0, 0, 1);
  
  endShape();
}

void generateTerrain() {
  // Altura base
  int baseHeight = WORLD_HEIGHT * CHUNK_SIZE / 2;
  
  // Generar el terreno con ruido Perlin
  for (int x = 0; x < WORLD_WIDTH * CHUNK_SIZE; x++) {
    for (int z = 0; z < WORLD_DEPTH * CHUNK_SIZE; z++) {
      // Calcular la altura del terreno usando ruido Perlin
      float noiseValue = noise(x * 0.05, z * 0.05);
      int height = baseHeight + floor(noiseValue * 6) - 3;
      
      // Generar terreno básico
      for (int y = 0; y < WORLD_HEIGHT * CHUNK_SIZE; y++) {
        if (y > height) {
          world[x][y][z] = AIR; // Aire por encima del terreno
        } else if (y == height) {
          // Determinar tipo de superficie
          float surfaceNoise = noise(x * 0.1, z * 0.1, 100);
          
          if (height < baseHeight - 1) {
            // Agua en áreas bajas
            world[x][y][z] = WATER;
            // Arena bajo el agua
            if (y == height) {
              world[x][y][z] = SAND;
            }
          } else if (surfaceNoise > 0.7) {
            world[x][y][z] = STONE; // Piedras
          } else {
            world[x][y][z] = GRASS; // Hierba
          }
        } else if (y > height - 3) {
          world[x][y][z] = DIRT; // Tierra bajo la superficie
        } else {
          world[x][y][z] = STONE; // Piedra en el fondo
        }
      }
    }
  }
  
  // Generar árboles
  generateTrees();
}

void generateTrees() {
  // Añadir algunos árboles aleatorios
  for (int i = 0; i < 15; i++) {
    int x = floor(random(2, WORLD_WIDTH * CHUNK_SIZE - 2));
    int z = floor(random(2, WORLD_DEPTH * CHUNK_SIZE - 2));
    
    // Encontrar la superficie
    for (int y = 0; y < WORLD_HEIGHT * CHUNK_SIZE - 7; y++) {
      if (world[x][y][z] == GRASS) {
        // Plantar un árbol
        int treeHeight = floor(random(4, 7));
        
        // Tronco
        for (int h = 1; h <= treeHeight; h++) {
          world[x][y-h][z] = WOOD;
        }
        
        // Hojas
        for (int dx = -2; dx <= 2; dx++) {
          for (int dz = -2; dz <= 2; dz++) {
            for (int dy = -3; dy <= -1; dy++) {
              int lx = x + dx;
              int ly = y - treeHeight + dy;
              int lz = z + dz;
              
              if (lx >= 0 && lx < WORLD_WIDTH * CHUNK_SIZE && 
                  ly >= 0 && ly < WORLD_HEIGHT * CHUNK_SIZE && 
                  lz >= 0 && lz < WORLD_DEPTH * CHUNK_SIZE) {
                // Distancia al centro del árbol
                float dist = sqrt(dx*dx + dy*dy + dz*dz);
                
                if (dist < 2.5 && world[lx][ly][lz] == AIR) {
                  world[lx][ly][lz] = LEAVES;
                }
              }
            }
          }
        }
        
        break;
      }
    }
  }
}

void raycast() {
  // Implementación simplificada de raycast para detectar el bloque seleccionado
  float maxDistance = BLOCK_SIZE * 5;
  float step = BLOCK_SIZE / 4;
  
  PVector direction = new PVector(cos(rotation.y) * cos(rotation.x),
                                  sin(rotation.x),
                                  sin(rotation.y) * cos(rotation.x));
  direction.normalize();
  
  PVector pos = position.copy();
  
  for (float d = 0; d < maxDistance; d += step) {
    pos.add(PVector.mult(direction, step));
    
    int x = floor(pos.x / BLOCK_SIZE);
    int y = floor(pos.y / BLOCK_SIZE);
    int z = floor(pos.z / BLOCK_SIZE);
    
    if (x >= 0 && x < WORLD_WIDTH * CHUNK_SIZE &&
        y >= 0 && y < WORLD_HEIGHT * CHUNK_SIZE &&
        z >= 0 && z < WORLD_DEPTH * CHUNK_SIZE) {
      
      if (world[x][y][z] != AIR) {
        // Dibujar contorno del bloque seleccionado
        pushMatrix();
        translate(x * BLOCK_SIZE, y * BLOCK_SIZE, z * BLOCK_SIZE);
        noFill();
        stroke(255, 255, 0);
        strokeWeight(2);
        box(BLOCK_SIZE);
        popMatrix();
        
        // Si el usuario hace clic, colocar o eliminar bloque
        if (mousePressed && millis() - lastPlaceTime > placeDelay) {
          lastPlaceTime = millis();
          
          // Botón izquierdo: eliminar bloque
          if (mouseButton == LEFT) {
            world[x][y][z] = AIR;
          } 
          // Botón derecho: colocar bloque
          else if (mouseButton == RIGHT) {
            // Calcular posición del nuevo bloque
            float dx = pos.x - (x * BLOCK_SIZE + BLOCK_SIZE/2);
            float dy = pos.y - (y * BLOCK_SIZE + BLOCK_SIZE/2);
            float dz = pos.z - (z * BLOCK_SIZE + BLOCK_SIZE/2);
            
            int nx = x;
            int ny = y;
            int nz = z;
            
            // Determinar en qué cara estamos para colocar el bloque adyacente
            if (abs(dx) > abs(dy) && abs(dx) > abs(dz)) {
              nx = (dx > 0) ? x + 1 : x - 1;
            } else if (abs(dy) > abs(dx) && abs(dy) > abs(dz)) {
              ny = (dy > 0) ? y + 1 : y - 1;
            } else {
              nz = (dz > 0) ? z + 1 : z - 1;
            }
            
            // Verificar que la posición esté dentro del mundo
            if (nx >= 0 && nx < WORLD_WIDTH * CHUNK_SIZE &&
                ny >= 0 && ny < WORLD_HEIGHT * CHUNK_SIZE &&
                nz >= 0 && nz < WORLD_DEPTH * CHUNK_SIZE &&
                world[nx][ny][nz] == AIR) {
              world[nx][ny][nz] = selectedBlock;
            }
          }
        }
        
        break;
      }
    }
  }
}

void drawInventory() {
  int slotSize = 40;
  int margin = 5;
  int totalWidth = (slotSize + margin) * inventory.length;
  int startX = (width - totalWidth) / 2;
  int startY = height - slotSize - 10;
  
  for (int i = 0; i < inventory.length; i++) {
    int x = startX + i * (slotSize + margin);
    
    // Dibujar slot
    stroke(200);
    if (blockInHand == i) {
      fill(100, 100, 255, 100);
    } else {
      fill(0, 150);
    }
    rect(x, startY, slotSize, slotSize);
    
    // Dibujar icono del bloque
    fill(getBlockColor(inventory[i]));
    noStroke();
    rect(x + 5, startY + 5, slotSize - 10, slotSize - 10);
    
    // Mostrar número (atajo de teclado)
    fill(255);
    textSize(12);
    text(i+1, x + 5, startY + 15);
  }
}

PImage loadBlockTexture(color c) {
  // Crear una textura simple con color base y algo de ruido
  PImage img = createImage(16, 16, RGB);
  img.loadPixels();
  
  // Color base
  for (int i = 0; i < img.pixels.length; i++) {
    // Añadir un poco de variación
    float noise = random(-20, 20);
    int r = constrain(int(red(c) + noise), 0, 255);
    int g = constrain(int(green(c) + noise), 0, 255);
    int b = constrain(int(blue(c) + noise), 0, 255);
    img.pixels[i] = color(r, g, b);
  }
  
  img.updatePixels();
  return img;
}

color getBlockColor(int blockType) {
  switch (blockType) {
    case GRASS: return color(34, 139, 34);
    case DIRT: return color(139, 69, 19);
    case STONE: return color(128, 128, 128);
    case WOOD: return color(160, 82, 45);
    case LEAVES: return color(0, 128, 0);
    case WATER: return color(0, 0, 255, 180);
    case SAND: return color(237, 201, 175);
    default: return color(0);
  }
}

String getBlockName(int blockType) {
  switch (blockType) {
    case GRASS: return "Césped";
    case DIRT: return "Tierra";
    case STONE: return "Piedra";
    case WOOD: return "Madera";
    case LEAVES: return "Hojas";
    case WATER: return "Agua";
    case SAND: return "Arena";
    default: return "Desconocido";
  }
}

void mouseMoved() {
  if (!isDragging) {
    lastMouse.x = mouseX;
    lastMouse.y = mouseY;
    isDragging = true;
  }
  
  // Calcular diferencia de movimiento
  float dx = (mouseX - lastMouse.x) * sensibility;
  float dy = (mouseY - lastMouse.y) * sensibility;
  
  // Actualizar rotación
  rotation.y += dx;
  rotation.x -= dy;
  
  // Limitar la rotación vertical
  rotation.x = constrain(rotation.x, -PI/2 + 0.1, PI/2 - 0.1);
  
  // Centrar el mouse
  if (mouseX < 50 || mouseX > width - 50 || mouseY < 50 || mouseY > height - 50) {
    robot.mouseMove(width/2, height/2);
    lastMouse.x = width/2;
    lastMouse.y = height/2;
  } else {
    lastMouse.x = mouseX;
    lastMouse.y = mouseY;
  }
}

void keyPressed() {
  keys[keyCode] = true;
  
  // Cambiar bloque seleccionado con teclas numéricas
  if (keyCode >= 49 && keyCode <= 57) { // Teclas 1-9
    int index = keyCode - 49;
    if (index < inventory.length) {
      blockInHand = index;
      selectedBlock = inventory[index];
    }
  }
  
  // Salir con ESC
  if (keyCode == ESC) {
    key = 0; // Prevenir cierre automático
    exit();
  }
}

void keyReleased() {
  keys[keyCode] = false;
}

// Robot para centrar el cursor
import java.awt.Robot;
import java.awt.AWTException;

Robot robot;

void setup() {
  // Resto del código de setup aquí...
  
  // Inicializar robot para manejo del mouse
  try {
    robot = new Robot();
  } catch (AWTException e) {
    println("No se pudo crear el robot");
  }
}
