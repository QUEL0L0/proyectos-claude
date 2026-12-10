// Constantes para las espadas
final int SWORD_NONE = 0;
final int SWORD_BASIC = 1;
final int SWORD_BOSS = 2;
final int SWORD_BOSS_PLUS = 3;

// Tiempo de respawn del boss en frames (60 fps × 60 segundos = 3600 frames)
final int BOSS_RESPAWN_TIME = 3600;

// Variables para control de espadas y boss
int currentSword = SWORD_NONE;
int bossRespawnTimer = 0;
int bossKillCount = 0;
PImage[] swordTextures;

// Añadir esta función en la sección de loadTextures()
void loadSwordTextures() {
  swordTextures = new PImage[4];
  swordTextures[SWORD_NONE] = createImage(TILE_SIZE, TILE_SIZE, ARGB);
  
  // Espada básica (gris)
  swordTextures[SWORD_BASIC] = createImage(TILE_SIZE, TILE_SIZE, ARGB);
  swordTextures[SWORD_BASIC].loadPixels();
  for (int y = 0; y < TILE_SIZE; y++) {
    for (int x = 0; x < TILE_SIZE; x++) {
      if ((x > TILE_SIZE/2-1 && x < TILE_SIZE/2+1 && y < TILE_SIZE*3/4) || 
          (y > TILE_SIZE/2-2 && y < TILE_SIZE/2+2 && x > TILE_SIZE/3 && x < TILE_SIZE*2/3)) {
        swordTextures[SWORD_BASIC].pixels[y * TILE_SIZE + x] = color(180, 180, 180);
      }
    }
  }
  swordTextures[SWORD_BASIC].updatePixels();
  
  // Espada del boss (roja)
  swordTextures[SWORD_BOSS] = createImage(TILE_SIZE, TILE_SIZE, ARGB);
  swordTextures[SWORD_BOSS].loadPixels();
  for (int y = 0; y < TILE_SIZE; y++) {
    for (int x = 0; x < TILE_SIZE; x++) {
      if ((x > TILE_SIZE/2-1 && x < TILE_SIZE/2+1 && y < TILE_SIZE*3/4) || 
          (y > TILE_SIZE/2-2 && y < TILE_SIZE/2+2 && x > TILE_SIZE/3 && x < TILE_SIZE*2/3)) {
        swordTextures[SWORD_BOSS].pixels[y * TILE_SIZE + x] = color(220, 50, 50);
      }
    }
  }
  swordTextures[SWORD_BOSS].updatePixels();
  
  // Espada del boss mejorada (púrpura)
  swordTextures[SWORD_BOSS_PLUS] = createImage(TILE_SIZE, TILE_SIZE, ARGB);
  swordTextures[SWORD_BOSS_PLUS].loadPixels();
  for (int y = 0; y < TILE_SIZE; y++) {
    for (int x = 0; x < TILE_SIZE; x++) {
      if ((x > TILE_SIZE/2-1 && x < TILE_SIZE/2+1 && y < TILE_SIZE*3/4) || 
          (y > TILE_SIZE/2-2 && y < TILE_SIZE/2+2 && x > TILE_SIZE/3 && x < TILE_SIZE*2/3)) {
        swordTextures[SWORD_BOSS_PLUS].pixels[y * TILE_SIZE + x] = color(180, 50, 220);
        
        // Añadir detalles brillantes
        if (random(1) < 0.2) {
          swordTextures[SWORD_BOSS_PLUS].pixels[y * TILE_SIZE + x] = color(220, 220, 255);
        }
      }
    }
  }
  swordTextures[SWORD_BOSS_PLUS].updatePixels();
}

// Modifica la función setup() para inicializar las espadas
void setup() {
  size(800, 600);
  frameRate(60);
  
  // Cargar texturas
  loadTextures();
  loadSwordTextures(); // Añadir esta línea
  
  // Resto del código de setup() sin cambios...
}

// Modifica la función draw() para incluir la actualización del respawn del boss
void draw() {
  // Actualizar lógica
  updateCamera();
  player.update();
  updateEnemies();
  
  // Actualizar timer de respawn del boss si está muerto
  if (boss == null) {
    bossRespawnTimer++;
    if (bossRespawnTimer >= BOSS_RESPAWN_TIME) {
      spawnBoss();
      bossRespawnTimer = 0;
    }
  } else {
    boss.update();
  }
  
  updateWorldTime();
  
  // Resto del código de draw() sin cambios...
}

// Añadir esta función para crear un nuevo boss
void spawnBoss() {
  int bossX = WORLD_WIDTH * TILE_SIZE / 2;
  int bossY = 100;
  
  boss = new Boss(bossX, bossY);
  
  // Aumentar la fuerza del boss en función de cuántas veces ha sido derrotado
  boss.health = 500 + (bossKillCount * 200);
  boss.baseDamage = 5 + (bossKillCount * 2);
  
  // Mostrar mensaje de advertencia
  showBossWarning();
}

// Función para mostrar un mensaje de advertencia cuando reaparece el boss
void showBossWarning() {
  // Esta función podría mostrar un mensaje en pantalla
  // La implementamos dentro de una clase dedicada a UI
}

// Modifica la función checkBossCollision() para incluir la lógica de las espadas
void checkBossCollision() {
  if (player.collidesWithBoss(boss)) {
    // El jefe golpea al jugador con daño basado en la cantidad de veces que ha resucitado
    player.takeDamage(boss.baseDamage);
    
    // Efecto de retroceso fuerte
    if (player.x < boss.x) {
      player.vx = -10;
    } else {
      player.vx = 10;
    }
  }
  
  // El jugador ataca al jefe
  if (mousePressed && 
      mouseX > boss.x - cameraX && 
      mouseX < boss.x + TILE_SIZE * 3 - cameraX && 
      mouseY > boss.y - cameraY && 
      mouseY < boss.y + TILE_SIZE * 3 - cameraY) {
    
    // Aplicar daño basado en la espada actual
    int damage = 1;
    if (currentSword == SWORD_BASIC) {
      damage = 2;  // La espada básica hace doble daño
    } else if (currentSword == SWORD_BOSS) {
      damage = 2;  // La espada del boss hace doble daño
    } else if (currentSword == SWORD_BOSS_PLUS) {
      damage = 3;  // La espada del boss mejorada hace triple daño
    }
    
    boss.takeDamage(damage);
    
    // Efectos visuales para el ataque
    addHitEffect(mouseX + cameraX, mouseY + cameraY);
    
    if (boss.health <= 0) {
      // Incrementar contador de muertes del boss
      bossKillCount++;
      
      // Determinar qué espada soltar según las veces que ha muerto
      if (bossKillCount == 1) {
        // Primera muerte: soltar espada de daño x2
        dropSword(boss.x + TILE_SIZE, boss.y + TILE_SIZE, SWORD_BOSS);
      } else {
        // Muertes subsecuentes: soltar espada de daño x3
        dropSword(boss.x + TILE_SIZE, boss.y + TILE_SIZE, SWORD_BOSS_PLUS);
      }
      
      // Iniciar timer de respawn
      bossRespawnTimer = 0;
      boss = null;
      
      // Mostrar mensaje de victoria
      showVictoryMessage();
    }
  }
}

// Función para soltar una espada en el mundo
void dropSword(float x, float y, int swordType) {
  // Crear una nueva entidad de espada en el mundo que el jugador puede recoger
  enemies.add(new SwordItem(x, y, swordType));
}

// Función para añadir efectos visuales de golpe
void addHitEffect(float x, float y) {
  // Si tienes un sistema de partículas, agregar partículas en la posición del golpe
  for (int i = 0; i < 10; i++) {
    // Crear partículas de impacto
    // Este es un placeholder, conectar con tu sistema de partículas
  }
}

// Función para mostrar mensaje de victoria
void showVictoryMessage() {
  // Esta función podría mostrar un mensaje en pantalla
  // Similar a showBossWarning()
}

// Añadir esta función para manejar la recogida de objetos
void checkItemPickup() {
  for (int i = enemies.size() - 1; i >= 0; i--) {
    if (enemies.get(i) instanceof SwordItem) {
      SwordItem sword = (SwordItem) enemies.get(i);
      
      // Verificar si el jugador toca la espada
      if (player.collidesWith(sword)) {
        // Recoger la espada
        currentSword = sword.swordType;
        enemies.remove(i);
        
        // Mostrar mensaje
        showPickupMessage(sword.swordType);
      }
    }
  }
}

// Función para mostrar mensaje al recoger objeto
void showPickupMessage(int swordType) {
  // Esta función podría mostrar un mensaje en pantalla
  // indicando qué espada recogió el jugador
}

// Modifica la clase Player para incluir la espada actual
class Player {
  // Mantener todas las variables y métodos existentes...
  
  // Añadir variables para la espada
  int attackCooldown = 0;
  final int ATTACK_COOLDOWN_MAX = 15; // Tiempo entre ataques
  
  // Modifica el método update() para incluir la actualización del cooldown
  void update() {
    // Código original de update()...
    
    // Actualizar cooldown de ataque
    if (attackCooldown > 0) {
      attackCooldown--;
    }
  }
  
  // Añadir método para dibujar al jugador con su espada
  void draw() {
    // Dibujar jugador
    int imgIndex = facingRight ? 0 : 1;
    image(playerTextures[imgIndex], x - cameraX, y - cameraY);
    
    // Dibujar espada si tiene una
    if (currentSword > SWORD_NONE) {
      float swordX = facingRight ? x + width - 5 : x - TILE_SIZE + 5;
      float swordY = y + TILE_SIZE/2;
      
      pushMatrix();
      translate(swordX - cameraX, swordY - cameraY);
      if (!facingRight) {
        scale(-1, 1);
        translate(-TILE_SIZE, 0);
      }
      
      // Rotar espada si está atacando
      if (attackCooldown > ATTACK_COOLDOWN_MAX - 5) {
        float angle = map(attackCooldown, ATTACK_COOLDOWN_MAX, ATTACK_COOLDOWN_MAX - 5, 0, PI/2);
        if (!facingRight) angle = -angle;
        rotate(angle);
      }
      
      image(swordTextures[currentSword], 0, 0);
      popMatrix();
    }
  }
  
  // Añadir método de ataque
  boolean attack() {
    if (attackCooldown <= 0) {
      attackCooldown = ATTACK_COOLDOWN_MAX;
      return true;
    }
    return false;
  }
}

// Modifica la clase Boss para incluir la variable de daño base
class Boss {
  // Mantener todas las variables y métodos existentes...
  
  // Añadir variable para daño base
  int baseDamage = 5;
  
  // Constructor actualizado
  Boss(float x, float y) {
    this.x = x;
    this.y = y;
    this.vx = 0;
    this.vy = 0;
    this.health = 500;
    this.baseDamage = 5;
  }
  
  // Resto de la clase sin cambios...
}

// Añadir una nueva clase para las espadas como objetos en el mundo
class SwordItem extends Enemy {
  int swordType;
  float rotation = 0;
  
  SwordItem(float x, float y, int swordType) {
    super(x, y);
    this.swordType = swordType;
    this.vx = 0;
    this.vy = 0;
  }
  
  void update() {
    // Hacer que la espada flote ligeramente
    y += sin(frameCount * 0.1) * 0.2;
    rotation += 0.02;
    
    // Aplicar gravedad si está en el aire
    if (!isOnGround()) {
      vy += GRAVITY * 0.5;
      y += vy;
    } else {
      vy = 0;
    }
  }
  
  void draw() {
    pushMatrix();
    translate(x - cameraX + TILE_SIZE/2, y - cameraY + TILE_SIZE/2);
    rotate(rotation);
    translate(-TILE_SIZE/2, -TILE_SIZE/2);
    
    // Efecto de brillo alrededor
    noStroke();
    fill(255, 255, 200, 50 + sin(frameCount * 0.1) * 30);
    ellipse(TILE_SIZE/2, TILE_SIZE/2, TILE_SIZE * 1.5, TILE_SIZE * 1.5);
    
    // Dibujar la espada
    image(swordTextures[swordType], 0, 0);
    popMatrix();
  }
}

// Modifica la función mousePressed() para incluir el ataque con espada
void mousePressed() {
  int mouseWorldX = mouseX + cameraX;
  int mouseWorldY = mouseY + cameraY;
  int tileX = mouseWorldX / TILE_SIZE;
  int tileY = mouseWorldY / TILE_SIZE;
  
  if (mouseButton == LEFT) {
    // Si tiene espada, atacar
    if (currentSword > SWORD_NONE) {
      if (player.attack()) {
        // Verificar enemigos en rango de la espada
        float attackRange = TILE_SIZE * 2;
        for (int i = enemies.size() - 1; i >= 0; i--) {
          Enemy enemy = enemies.get(i);
          if (!(enemy instanceof SwordItem) && 
              dist(player.x + player.width/2, player.y + player.height/2, 
                   enemy.x + TILE_SIZE/2, enemy.y + TILE_SIZE/2) < attackRange) {
            
            // Aplicar daño basado en la espada
            int damage = 1;
            if (currentSword == SWORD_BASIC) damage = 2;
            else if (currentSword == SWORD_BOSS) damage = 2;
            else if (currentSword == SWORD_BOSS_PLUS) damage = 3;
            
            // Eliminar enemigo (en un juego más complejo tendría HP)
            enemies.remove(i);
            
            // Generar loot
            addLoot();
          }
        }
      }
    } else {
      // Romper bloque (código original)
      if (tileX >= 0 && tileX < WORLD_WIDTH && tileY >= 0 && tileY < WORLD_HEIGHT) {
        world[tileX][tileY] = new Tile(AIR);
      }
    }
  } else if (mouseButton == RIGHT) {
    // Código original de colocar bloques
    if (tileX >= 0 && tileX < WORLD_WIDTH && tileY >= 0 && tileY < WORLD_HEIGHT) {
      if (world[tileX][tileY].type == AIR && isAdjacentToSolid(tileX, tileY)) {
        int selectedType = inventory[selectedInventorySlot];
        world[tileX][tileY] = new Tile(selectedType);
      }
    }
  }
}

// Actualiza la función drawPlayer() para usar el método draw de la clase Player
void drawPlayer() {
  player.draw();
}

// Actualiza la función drawEnemies() para dibujar también las espadas
void drawEnemies() {
  for (Enemy enemy : enemies) {
    if (enemy instanceof SwordItem) {
      ((SwordItem)enemy).draw();
    } else {
      image(enemyTexture, enemy.x - cameraX, enemy.y - cameraY);
    }
  }
}

// Actualiza la función drawUI() para mostrar información de la espada actual
void drawUI() {
  // Código original de drawUI()...
  
  // Añadir información de la espada
  if (currentSword > SWORD_NONE) {
    fill(255);
    String swordName = "Espada desconocida";
    String damageText = "Daño: x1";
    
    if (currentSword == SWORD_BASIC) {
      swordName = "Espada Básica";
      damageText = "Daño: x2";
    } else if (currentSword == SWORD_BOSS) {
      swordName = "Espada del Boss";
      damageText = "Daño: x2";
    } else if (currentSword == SWORD_BOSS_PLUS) {
      swordName = "Espada del Boss+";
      damageText = "Daño: x3";
    }
    
    text(swordName, 10, height - 100);
    text(damageText, 10, height - 115);
    
    // Dibujar la espada en UI
    image(swordTextures[currentSword], 100, height - 115);
  }
  
  // Mostrar timer de respawn del boss si está muerto
  if (boss == null && bossKillCount > 0) {
    fill(180, 20, 220);
    text("Boss respawn: " + int((BOSS_RESPAWN_TIME - bossRespawnTimer) / 60) + "s", width - 210, 55);
  }
}
