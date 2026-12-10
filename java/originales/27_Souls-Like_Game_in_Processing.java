import java.util.ArrayList;

// Game state variables
Player player;
ArrayList<Enemy> enemies;
ArrayList<Projectile> projectiles;
PVector camera;

// Game settings
float WORLD_WIDTH = 2000;
float WORLD_HEIGHT = 2000;

void setup() {
  size(800, 600);
  smooth();
  
  // Initialize game objects
  player = new Player(width/2, height/2);
  enemies = new ArrayList<Enemy>();
  projectiles = new ArrayList<Projectile>();
  camera = new PVector(player.pos.x - width/2, player.pos.y - height/2);
  
  // Spawn initial enemies
  for (int i = 0; i < 5; i++) {
    enemies.add(new Enemy(random(WORLD_WIDTH), random(WORLD_HEIGHT)));
  }
}

void draw() {
  // Camera follow
  camera.x = lerp(camera.x, player.pos.x - width/2, 0.1);
  camera.y = lerp(camera.y, player.pos.y - height/2, 0.1);
  
  // Apply camera translation
  pushMatrix();
  translate(-camera.x, -camera.y);
  
  // Background
  background(100, 150, 100);
  
  // Update and display game objects
  player.update();
  player.display();
  
  for (int i = enemies.size() - 1; i >= 0; i--) {
    Enemy enemy = enemies.get(i);
    enemy.update(player);
    enemy.display();
    
    // Check for collisions
    if (player.checkCollision(enemy)) {
      player.takeDamage(enemy.damage);
    }
  }
  
  // Update projectiles
  for (int i = projectiles.size() - 1; i >= 0; i--) {
    Projectile proj = projectiles.get(i);
    proj.update();
    proj.display();
    
    // Check projectile collisions with enemies
    for (int j = enemies.size() - 1; j >= 0; j--) {
      Enemy enemy = enemies.get(j);
      if (proj.checkCollision(enemy)) {
        enemy.takeDamage(proj.damage);
        projectiles.remove(i);
        
        if (enemy.health <= 0) {
          enemies.remove(j);
        }
        break;
      }
    }
  }
  
  // UI overlay
  popMatrix();
  drawUI();
}

void drawUI() {
  // Health bar
  fill(255, 0, 0);
  rect(10, 10, player.health * 2, 20);
  
  // Stamina bar
  fill(0, 0, 255);
  rect(10, 40, player.stamina * 2, 20);
}

void keyPressed() {
  player.handleKeyPress();
}

void keyReleased() {
  player.handleKeyRelease();
}

void mousePressed() {
  // Cast projectile towards mouse
  PVector mouseWorldPos = new PVector(mouseX + camera.x, mouseY + camera.y);
  projectiles.add(player.castProjectile(mouseWorldPos));
}

class Player {
  PVector pos;
  PVector vel;
  float health;
  float stamina;
  float speed;
  float maxHealth;
  float maxStamina;
  
  Player(float x, float y) {
    pos = new PVector(x, y);
    vel = new PVector(0, 0);
    maxHealth = 100;
    maxStamina = 100;
    health = maxHealth;
    stamina = maxStamina;
    speed = 5;
  }
  
  void update() {
    // Movement
    pos.add(vel);
    
    // Stamina regeneration
    stamina = min(stamina + 0.5, maxStamina);
    
    // World bounds
    pos.x = constrain(pos.x, 0, WORLD_WIDTH);
    pos.y = constrain(pos.y, 0, WORLD_HEIGHT);
  }
  
  void display() {
    pushMatrix();
    translate(pos.x, pos.y);
    fill(0, 200, 0);
    ellipse(0, 0, 40, 40);
    popMatrix();
  }
  
  void handleKeyPress() {
    if (key == 'w') vel.y = -speed;
    if (key == 's') vel.y = speed;
    if (key == 'a') vel.x = -speed;
    if (key == 'd') vel.x = speed;
  }
  
  void handleKeyRelease() {
    if (key == 'w' || key == 's') vel.y = 0;
    if (key == 'a' || key == 'd') vel.x = 0;
  }
  
  Projectile castProjectile(PVector target) {
    if (stamina >= 10) {
      stamina -= 10;
      return new Projectile(pos.copy(), PVector.sub(target, pos).normalize().mult(10));
    }
    return null;
  }
  
  void takeDamage(float damage) {
    health = max(0, health - damage);
  }
  
  boolean checkCollision(Enemy enemy) {
    return PVector.dist(pos, enemy.pos) < 40;
  }
}

class Enemy {
  PVector pos;
  float health;
  float damage;
  float speed;
  
  Enemy(float x, float y) {
    pos = new PVector(x, y);
    health = 50;
    damage = 10;
    speed = 2;
  }
  
  void update(Player player) {
    // Simple enemy AI: move towards player
    PVector direction = PVector.sub(player.pos, pos).normalize();
    pos.add(direction.mult(speed));
  }
  
  void display() {
    pushMatrix();
    translate(pos.x, pos.y);
    fill(200, 0, 0);
    ellipse(0, 0, 30, 30);
    popMatrix();
  }
  
  void takeDamage(float damage) {
    health = max(0, health - damage);
  }
}

class Projectile {
  PVector pos;
  PVector vel;
  float damage;
  
  Projectile(PVector start, PVector velocity) {
    pos = start.copy();
    vel = velocity;
    damage = 20;
  }
  
  void update() {
    pos.add(vel);
  }
  
  void display() {
    pushMatrix();
    translate(pos.x, pos.y);
    fill(255, 255, 0);
    ellipse(0, 0, 10, 10);
    popMatrix();
  }
  
  boolean checkCollision(Enemy enemy) {
    return PVector.dist(pos, enemy.pos) < 20;
  }
}
