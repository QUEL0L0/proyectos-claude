// Juego tipo Terraria en Processing
// Variables de configuración
final int TILE_SIZE = 32;
final int WORLD_WIDTH = 100;
final int WORLD_HEIGHT = 60;
final float GRAVITY = 0.5;
final float JUMP_FORCE = 12;
final float PLAYER_SPEED = 5;

// Tipos de bloques
final int AIR = 0;
final int DIRT = 1;
final int STONE = 2;
final int GRASS = 3;
final int WOOD = 4;
final int LEAVES = 5;

// Colores de bloques
color[] blockColors = {
  color(135, 206, 235), // AIR (cielo)
  color(139, 69, 19),   // DIRT
  color(128, 128, 128), // STONE
  color(124, 252, 0),   // GRASS
  color(160, 82, 45),   // WOOD
  color(34, 139, 34)    // LEAVES
};

// Variables del mundo
int[][] world;
float cameraX = 0;
float cameraY = 0;

// Variables del jugador
float playerX;
float playerY;
float playerWidth = TILE_SIZE * 0.8;
float playerHeight = TILE_SIZE * 1.8;
float playerVelocityX = 0;
float playerVelocityY = 0;
boolean playerJumping = false;
int selectedBlock = DIRT;
int[] inventory = {DIRT, STONE, GRASS, WOOD, LEAVES};

// Control de teclas
boolean[] keys = new boolean[256];

void setup() {
  size(1024, 768);
  
  // Inicializar el mundo
  world = new int[WORLD_WIDTH][WORLD_HEIGHT];
  generateWorld();
  
  // Posicionar al jugador en la superficie
  playerX = WORLD_WIDTH * TILE_SIZE / 2;
  playerY = 0;
  // Buscar la superficie en la posición inicial del jugador
  for (int y = 0; y < WORLD_HEIGHT; y++) {
    if (world[WORLD_WIDTH/2][y] != AIR) {
      playerY = y * TILE_SIZE - playerHeight;
      break;
    }
  }
}

void draw() {
  background(135, 206, 235); // Color de cielo
  
  // Actualizar la cámara para seguir al jugador
  cameraX = playerX - width/2;
  cameraY = playerY - height/2;
  
  // Restringir la cámara dentro de los límites del mundo
  cameraX = constrain(cameraX, 0, WORLD_WIDTH * TILE_SIZE - width);
  cameraY = constrain(cameraY, 0, WORLD_HEIGHT * TILE_SIZE - height);
  
  // Dibujar el mundo
  renderWorld();
  
  // Actualizar y dibujar al jugador
  updatePlayer();
  renderPlayer();
  
  // Dibujar interfaz
  drawUI();
  
  // Manejar la interacción del mouse
  handleMouseInput();
}

void generateWorld() {
  // Generar terreno usando ruido de Perlin
  float noiseScale = 0.1;
  
  // Generar superficie
  for (int x = 0; x < WORLD_WIDTH; x++) {
    // Altura de superficie usando ruido
    float surfaceHeight = noise(x * noiseScale) * 15 + WORLD_HEIGHT/3;
    int surfaceY = (int)surfaceHeight;
    
    // Llenar el mundo
    for (int y = 0; y < WORLD_HEIGHT; y++) {
      if (y < surfaceY) {
        world[x][y] = AIR;  // Aire arriba de la superficie
      } else if (y == surfaceY) {
        world[x][y] = GRASS;  // Capa superior es pasto
      } else if (y < surfaceY + 4) {
        world[x][y] = DIRT;  // Capas de tierra
      } else {
        // Más profundo es piedra
        world[x][y] = STONE;
      }
    }
  }
  
  // Generar árboles
  for (int x = 5; x < WORLD_WIDTH-5; x += 10) {
    // Encontrar la superficie
    for (int y = 0; y < WORLD_HEIGHT; y++) {
      if (world[x][y] == GRASS) {
        // 50% de posibilidad de generar un árbol
        if (random(1) < 0.5) {
          generateTree(x, y-1);
        }
        break;
      }
    }
  }
}

void generateTree(int x, int y) {
  int treeHeight = (int)random(4, 7);
  
  // Tronco
  for (int i = 0; i < treeHeight; i++) {
    if (y-i >= 0) world[x][y-i] = WOOD;
  }
  
  // Hojas
  int leafRadius = 2;
  for (int lx = x-leafRadius; lx <= x+leafRadius; lx++) {
    for (int ly = y-treeHeight-leafRadius; ly <= y-treeHeight+leafRadius; ly++) {
      if (lx >= 0 && lx < WORLD_WIDTH && ly >= 0 && ly < WORLD_HEIGHT) {
        if (dist(x, y-treeHeight, lx, ly) <= leafRadius+0.5) {
          if (world[lx][ly] == AIR) world[lx][ly] = LEAVES;
        }
      }
    }
  }
}

void renderWorld() {
  // Calcular los límites de renderizado basados en la cámara
  int startX = max(0, floor(cameraX / TILE_SIZE));
  int endX = min(WORLD_WIDTH, ceil((cameraX + width) / TILE_SIZE) + 1);
  int startY = max(0, floor(cameraY / TILE_SIZE));
  int endY = min(WORLD_HEIGHT, ceil((cameraY + height) / TILE_SIZE) + 1);
  
  // Dibujar los bloques visibles
  for (int x = startX; x < endX; x++) {
    for (int y = startY; y < endY; y++) {
      int blockType = world[x][y];
      if (blockType != AIR) {
        fill(blockColors[blockType]);
        noStroke();
        rect(x * TILE_SIZE - cameraX, y * TILE_SIZE - cameraY, TILE_SIZE, TILE_SIZE);
      }
    }
  }
}

void updatePlayer() {
  // Mover jugador horizontalmente
  if (keys['a'] || keys['A']) {
    playerVelocityX = -PLAYER_SPEED;
  } else if (keys['d'] || keys['D']) {
    playerVelocityX = PLAYER_SPEED;
  } else {
    playerVelocityX *= 0.8; // Fricción
  }
  
  // Aplicar gravedad
  playerVelocityY += GRAVITY;
  
  // Verificar colisiones antes de mover
  float newX = playerX + playerVelocityX;
  float newY = playerY + playerVelocityY;
  
  // Colisión horizontal
  if (!checkCollision(newX, playerY)) {
    playerX = newX;
  } else {
    playerVelocityX = 0;
  }
  
  // Colisión vertical
  if (!checkCollision(playerX, newY)) {
    playerY = newY;
    playerJumping = true;
  } else {
    if (playerVelocityY > 0) {
      playerJumping = false;
    }
    playerVelocityY = 0;
  }
  
  // Permitir saltar si está en el suelo
  if (!playerJumping && (keys['w'] || keys['W'])) {
    playerVelocityY = -JUMP_FORCE;
    playerJumping = true;
  }
}

boolean checkCollision(float x, float y) {
  // Convertir las esquinas del jugador a coordenadas de mundo
  int leftTile = floor(x / TILE_SIZE);
  int rightTile = floor((x + playerWidth - 1) / TILE_SIZE);
  int topTile = floor(y / TILE_SIZE);
  int bottomTile = floor((y + playerHeight - 1) / TILE_SIZE);
  
  // Verificar que estamos dentro de los límites del mundo
  if (leftTile < 0 || rightTile >= WORLD_WIDTH || topTile < 0 || bottomTile >= WORLD_HEIGHT) {
    return true;
  }
  
  // Verificar cada esquina para colisiones
  for (int tileX = leftTile; tileX <= rightTile; tileX++) {
    for (int tileY = topTile; tileY <= bottomTile; tileY++) {
      if (world[tileX][tileY] != AIR) {
        return true;
      }
    }
  }
  
  return false;
}

void renderPlayer() {
  // Dibujar el jugador
  fill(255, 100, 100);
  rect(playerX - cameraX, playerY - cameraY, playerWidth, playerHeight);
}

void drawUI() {
  // Dibujar inventario
  int inventoryWidth = inventory.length * 50;
  int startX = width/2 - inventoryWidth/2;
  int y = height - 60;
  
  for (int i = 0; i < inventory.length; i++) {
    // Casilla de inventario
    if (inventory[i] == selectedBlock) {
      stroke(255, 215, 0);
      strokeWeight(3);
    } else {
      stroke(100);
      strokeWeight(1);
    }
    fill(60);
    rect(startX + i*50, y, 40, 40);
    
    // Bloque en el inventario
    noStroke();
    fill(blockColors[inventory[i]]);
    rect(startX + i*50 + 10, y + 10, 20, 20);
    
    // Número de tecla para seleccionar
    fill(255);
    textAlign(LEFT, TOP);
    text((i+1), startX + i*50 + 5, y + 2);
  }
  
  // Instrucciones
  fill(0, 0, 0, 150);
  noStroke();
  rect(10, 10, 250, 100);
  fill(255);
  textAlign(LEFT, TOP);
  text("Controles:\nW/A/S/D - Moverse\nClick Izq - Romper bloque\nClick Der - Colocar bloque\n1-5 - Seleccionar bloque", 20, 20);
}

void handleMouseInput() {
  // Convertir coordenadas de mouse a coordenadas de mundo
  int tileX = floor((mouseX + cameraX) / TILE_SIZE);
  int tileY = floor((mouseY + cameraY) / TILE_SIZE);
  
  // Verificar si está dentro de los límites del mundo
  if (tileX >= 0 && tileX < WORLD_WIDTH && tileY >= 0 && tileY < WORLD_HEIGHT) {
    // Resaltar el bloque seleccionado
    stroke(255);
    noFill();
    rect(tileX * TILE_SIZE - cameraX, tileY * TILE_SIZE - cameraY, TILE_SIZE, TILE_SIZE);
    
    // Romper bloque (click izquierdo)
    if (mousePressed && mouseButton == LEFT) {
      // Verificar distancia para evitar romper bloques muy lejos
      float distance = dist(playerX + playerWidth/2, playerY + playerHeight/2, 
                          tileX * TILE_SIZE + TILE_SIZE/2, tileY * TILE_SIZE + TILE_SIZE/2);
      if (distance < TILE_SIZE * 5) {
        world[tileX][tileY] = AIR;
      }
    }
    
    // Colocar bloque (click derecho)
    if (mousePressed && mouseButton == RIGHT && world[tileX][tileY] == AIR) {
      // Verificar distancia para evitar colocar bloques muy lejos
      float distance = dist(playerX + playerWidth/2, playerY + playerHeight/2, 
                          tileX * TILE_SIZE + TILE_SIZE/2, tileY * TILE_SIZE + TILE_SIZE/2);
      if (distance < TILE_SIZE * 5) {
        world[tileX][tileY] = selectedBlock;
      }
    }
  }
}

// Manejar teclas presionadas
void keyPressed() {
  keys[keyCode] = true;
  
  // Seleccionar bloque con teclas numéricas
  if (key >= '1' && key <= '5') {
    int index = key - '1';
    if (index < inventory.length) {
      selectedBlock = inventory[index];
    }
  }
}

// Manejar teclas liberadas
void keyReleased() {
  keys[keyCode] = false;
}
