import pygame
import random
import noise
import math

# Inicialización de pygame
pygame.init()
WIDTH, HEIGHT = 1200, 700
screen = pygame.display.set_mode((WIDTH, HEIGHT))
pygame.display.set_caption("Mi Juego Estilo Terraria")
clock = pygame.time.Clock()

# Colores
SKY_BLUE = (135, 206, 235)
BROWN = (139, 69, 19)
GREEN = (34, 139, 34)
GRAY = (128, 128, 128)
DARK_GRAY = (105, 105, 105)
BLUE = (30, 144, 255)
WHITE = (255, 255, 255)

# Tamaño del bloque
BLOCK_SIZE = 32

# Dimensiones del mundo
WORLD_WIDTH = 300
WORLD_HEIGHT = 150

# Definición de tipos de bloques
BLOCK_TYPES = {
    0: None,  # Aire
    1: {"name": "Dirt", "color": BROWN, "hardness": 1},
    2: {"name": "Stone", "color": GRAY, "hardness": 2},
    3: {"name": "Grass", "color": GREEN, "hardness": 1},
    4: {"name": "Water", "color": BLUE, "hardness": 0, "liquid": True},
    5: {"name": "Ore", "color": (212, 175, 55), "hardness": 3}
}

# Clase Jugador
class Player:
    def __init__(self, x, y):
        self.x = x
        self.y = y
        self.width = BLOCK_SIZE - 10
        self.height = BLOCK_SIZE * 2 - 10
        self.vel_x = 0
        self.vel_y = 0
        self.jumping = False
        self.gravity = 0.5
        self.inventory = {}
        self.selected_item = None
        self.health = 100
        self.max_health = 100
        self.facing_right = True
        
    def update(self, world):
        # Gravedad
        self.vel_y += self.gravity
        
        # Colisiones horizontales
        self.x += self.vel_x
        rect = pygame.Rect(self.x, self.y, self.width, self.height)
        
        for y in range(max(0, int(self.y // BLOCK_SIZE)), min(WORLD_HEIGHT, int((self.y + self.height) // BLOCK_SIZE) + 1)):
            for x in range(max(0, int(self.x // BLOCK_SIZE)), min(WORLD_WIDTH, int((self.x + self.width) // BLOCK_SIZE) + 1)):
                if world[y][x] != 0 and BLOCK_TYPES[world[y][x]].get("liquid", False) == False:
                    block_rect = pygame.Rect(x * BLOCK_SIZE, y * BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE)
                    if rect.colliderect(block_rect):
                        if self.vel_x > 0:
                            self.x = block_rect.left - self.width
                        if self.vel_x < 0:
                            self.x = block_rect.right
        
        # Colisiones verticales
        self.y += self.vel_y
        rect = pygame.Rect(self.x, self.y, self.width, self.height)
        
        for y in range(max(0, int(self.y // BLOCK_SIZE)), min(WORLD_HEIGHT, int((self.y + self.height) // BLOCK_SIZE) + 1)):
            for x in range(max(0, int(self.x // BLOCK_SIZE)), min(WORLD_WIDTH, int((self.x + self.width) // BLOCK_SIZE) + 1)):
                if world[y][x] != 0 and BLOCK_TYPES[world[y][x]].get("liquid", False) == False:
                    block_rect = pygame.Rect(x * BLOCK_SIZE, y * BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE)
                    if rect.colliderect(block_rect):
                        if self.vel_y > 0:
                            self.y = block_rect.top - self.height
                            self.vel_y = 0
                            self.jumping = False
                        if self.vel_y < 0:
                            self.y = block_rect.bottom
                            self.vel_y = 0
        
        # Limitar al jugador dentro del mundo
        if self.x < 0:
            self.x = 0
        if self.x > WORLD_WIDTH * BLOCK_SIZE - self.width:
            self.x = WORLD_WIDTH * BLOCK_SIZE - self.width
            
    def draw(self, surface, camera_x, camera_y):
        draw_x = self.x - camera_x
        draw_y = self.y - camera_y
        
        # Dibujar cuerpo del jugador
        pygame.draw.rect(surface, (255, 182, 193), (draw_x, draw_y, self.width, self.height))
        
        # Dibujar cabeza
        pygame.draw.circle(surface, (255, 218, 185), (int(draw_x + self.width/2), int(draw_y + self.width/2)), int(self.width/2))
        
        # Dibujar ojos
        eye_offset = 5 if self.facing_right else -5
        pygame.draw.circle(surface, (0, 0, 0), (int(draw_x + self.width/2 + eye_offset), int(draw_y + self.width/2 - 2)), 3)
        
        # Barra de salud
        health_width = int((self.health / self.max_health) * 50)
        pygame.draw.rect(surface, (255, 0, 0), (draw_x, draw_y - 10, 50, 5))
        pygame.draw.rect(surface, (0, 255, 0), (draw_x, draw_y - 10, health_width, 5))
        
    def mine_block(self, x, y, world):
        block_type = world[y][x]
        if block_type != 0:
            # Añadir al inventario
            if block_type in self.inventory:
                self.inventory[block_type] += 1
            else:
                self.inventory[block_type] = 1
            
            # Eliminar el bloque del mundo
            world[y][x] = 0
            
    def place_block(self, x, y, block_type, world):
        if world[y][x] == 0 and self.inventory.get(block_type, 0) > 0:
            world[y][x] = block_type
            self.inventory[block_type] -= 1
            if self.inventory[block_type] == 0:
                del self.inventory[block_type]

# Generación de mundo con Perlin Noise
def generate_world():
    world = [[0 for _ in range(WORLD_WIDTH)] for _ in range(WORLD_HEIGHT)]
    
    # Parámetros para Perlin Noise
    scale = 50.0
    octaves = 6
    persistence = 0.5
    lacunarity = 2.0
    
    # Altura base del terreno (1/3 del mundo)
    base_height = WORLD_HEIGHT // 3
    
    # Generar la superficie con Perlin noise
    for x in range(WORLD_WIDTH):
        # Calcular la altura usando Perlin noise
        height = noise.pnoise1(x / scale, octaves=octaves, persistence=persistence, lacunarity=lacunarity)
        # Normalizar la altura
        height = int(height * 15 + base_height)
        
        # Establecer bloques
        for y in range(WORLD_HEIGHT):
            if y > height + 15:  # Capas profundas: piedra y menas
                world[y][x] = 2  # Piedra
                # Añadir menas con baja probabilidad
                if random.random() < 0.02:
                    world[y][x] = 5  # Mena
            elif y > height:  # Tierra bajo la superficie
                world[y][x] = 1  # Tierra
            elif y == height:  # Superficie con césped
                world[y][x] = 3  # Césped
            # El resto es aire (0)
    
    # Añadir cuevas
    for _ in range(50):  # Número de intentos de cuevas
        cave_x = random.randint(0, WORLD_WIDTH - 1)
        cave_y = random.randint(base_height + 5, WORLD_HEIGHT - 1)
        
        # Tamaño aleatorio de la cueva
        cave_size = random.randint(5, 15)
        
        # Crear una cueva circular
        for dy in range(-cave_size, cave_size + 1):
            for dx in range(-cave_size, cave_size + 1):
                nx, ny = cave_x + dx, cave_y + dy
                if 0 <= nx < WORLD_WIDTH and 0 <= ny < WORLD_HEIGHT:
                    # Fórmula para círculo
                    if dx*dx + dy*dy <= cave_size*cave_size:
                        world[ny][nx] = 0  # Aire
    
    # Añadir agua en depresiones cerca de la superficie
    for x in range(WORLD_WIDTH):
        for y in range(base_height - 5, base_height + 10):
            if 0 <= y < WORLD_HEIGHT and world[y][x] == 0:
                if random.random() < 0.2:  # 20% de probabilidad
                    is_depression = True
                    
                    # Verificar si es una depresión (bloques a los lados)
                    for check_x in range(max(0, x-2), min(WORLD_WIDTH, x+3)):
                        if check_x != x and 0 <= y < WORLD_HEIGHT and world[y][check_x] == 0:
                            is_depression = False
                            break
                    
                    if is_depression:
                        # Llenar con agua
                        world[y][x] = 4  # Agua
    
    return world

# Clase cámara
class Camera:
    def __init__(self, width, height):
        self.x = 0
        self.y = 0
        self.width = width
        self.height = height
        
    def update(self, target_x, target_y):
        # Centrar la cámara en el jugador
        self.x = target_x - self.width // 2
        self.y = target_y - self.height // 2
        
        # Limitar la cámara al mundo
        self.x = max(0, min(self.x, WORLD_WIDTH * BLOCK_SIZE - self.width))
        self.y = max(0, min(self.y, WORLD_HEIGHT * BLOCK_SIZE - self.height))

# Función principal del juego
def main():
    # Generar mundo
    world = generate_world()
    
    # Crear jugador en la superficie del mundo
    spawn_x = WORLD_WIDTH // 2
    spawn_y = 0
    # Encontrar la primera superficie sólida
    while spawn_y < WORLD_HEIGHT and world[spawn_y][spawn_x] == 0:
        spawn_y += 1
    
    player = Player(spawn_x * BLOCK_SIZE, (spawn_y - 2) * BLOCK_SIZE)
    
    # Crear cámara
    camera = Camera(WIDTH, HEIGHT)
    
    # Tiempo
    day_time = 0
    day_length = 24000  # En milisegundos
    
    # Variables de juego
    running = True
    mining = False
    selected_block = 1
    
    # Bucle principal
    while running:
        # Actualizar tiempo
        day_time = (day_time + 1) % day_length
        day_ratio = day_time / day_length
        
        # Calcular color del cielo basado en el tiempo
        if day_ratio < 0.25:  # Amanecer
            sky_r = int(135 + (day_ratio / 0.25) * (200 - 135))
            sky_g = int(206 + (day_ratio / 0.25) * (200 - 206))
            sky_b = int(235 + (day_ratio / 0.25) * (255 - 235))
        elif day_ratio < 0.75:  # Día
            sky_r = 200
            sky_g = 200
            sky_b = 255
        else:  # Atardecer/noche
            night_ratio = (day_ratio - 0.75) / 0.25
            sky_r = int(200 - night_ratio * (200 - 20))
            sky_g = int(200 - night_ratio * (200 - 20))
            sky_b = int(255 - night_ratio * (255 - 50))
        
        sky_color = (sky_r, sky_g, sky_b)
        
        # Manejo de eventos
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                running = False
            elif event.type == pygame.KEYDOWN:
                if event.key == pygame.K_LEFT:
                    player.vel_x = -5
                    player.facing_right = False
                elif event.key == pygame.K_RIGHT:
                    player.vel_x = 5
                    player.facing_right = True
                elif event.key == pygame.K_UP or event.key == pygame.K_SPACE:
                    if not player.jumping:
                        player.vel_y = -10
                        player.jumping = True
                elif event.key == pygame.K_1:
                    selected_block = 1  # Tierra
                elif event.key == pygame.K_2:
                    selected_block = 2  # Piedra
                elif event.key == pygame.K_3:
                    selected_block = 3  # Césped
                elif event.key == pygame.K_ESCAPE:
                    running = False
            elif event.type == pygame.KEYUP:
                if event.key in (pygame.K_LEFT, pygame.K_RIGHT):
                    player.vel_x = 0
            elif event.type == pygame.MOUSEBUTTONDOWN:
                if event.button == 1:  # Botón izquierdo (minar)
                    mining = True
                elif event.button == 3:  # Botón derecho (colocar)
                    mouse_x, mouse_y = pygame.mouse.get_pos()
                    block_x = int((mouse_x + camera.x) // BLOCK_SIZE)
                    block_y = int((mouse_y + camera.y) // BLOCK_SIZE)
                    if 0 <= block_x < WORLD_WIDTH and 0 <= block_y < WORLD_HEIGHT:
                        player.place_block(block_x, block_y, selected_block, world)
            elif event.type == pygame.MOUSEBUTTONUP:
                if event.button == 1:  # Botón izquierdo
                    mining = False
        
        # Actualizar jugador
        player.update(world)
        
        # Actualizar cámara
        camera.update(player.x + player.width // 2, player.y + player.height // 2)
        
        # Minar si se está presionando el botón
        if mining:
            mouse_x, mouse_y = pygame.mouse.get_pos()
            block_x = int((mouse_x + camera.x) // BLOCK_SIZE)
            block_y = int((mouse_y + camera.y) // BLOCK_SIZE)
            if 0 <= block_x < WORLD_WIDTH and 0 <= block_y < WORLD_HEIGHT:
                # Comprobar distancia al jugador
                player_center_x = player.x + player.width // 2
                player_center_y = player.y + player.height // 2
                block_center_x = block_x * BLOCK_SIZE + BLOCK_SIZE // 2
                block_center_y = block_y * BLOCK_SIZE + BLOCK_SIZE // 2
                distance = math.sqrt((player_center_x - block_center_x)**2 + (player_center_y - block_center_y)**2)
                
                if distance < 100:  # Radio de alcance
                    player.mine_block(block_x, block_y, world)
        
        # Renderizado
        screen.fill(sky_color)  # Fondo del cielo
        
        # Dibujar bloques visibles
        start_x = max(0, int(camera.x // BLOCK_SIZE))
        end_x = min(WORLD_WIDTH, int((camera.x + WIDTH) // BLOCK_SIZE) + 1)
        start_y = max(0, int(camera.y // BLOCK_SIZE))
        end_y = min(WORLD_HEIGHT, int((camera.y + HEIGHT) // BLOCK_SIZE) + 1)
        
        for y in range(start_y, end_y):
            for x in range(start_x, end_x):
                block_type = world[y][x]
                if block_type != 0:  # Si no es aire
                    block_info = BLOCK_TYPES[block_type]
                    draw_x = x * BLOCK_SIZE - camera.x
                    draw_y = y * BLOCK_SIZE - camera.y
                    
                    # Dibujar bloque
                    pygame.draw.rect(screen, block_info["color"], (draw_x, draw_y, BLOCK_SIZE, BLOCK_SIZE))
                    
                    # Dibujar borde para bloques sólidos
                    if not block_info.get("liquid", False):
                        pygame.draw.rect(screen, (0, 0, 0), (draw_x, draw_y, BLOCK_SIZE, BLOCK_SIZE), 1)
        
        # Dibujar jugador
        player.draw(screen, camera.x, camera.y)
        
        # Dibujar interfaz de usuario
        # Inventario
        inventory_y = 10
        font = pygame.font.Font(None, 24)
        for block_type, count in player.inventory.items():
            block_info = BLOCK_TYPES[block_type]
            pygame.draw.rect(screen, block_info["color"], (10, inventory_y, 20, 20))
            pygame.draw.rect(screen, (0, 0, 0), (10, inventory_y, 20, 20), 1)
            text = font.render(f"{block_info['name']}: {count}", True, WHITE)
            screen.blit(text, (40, inventory_y))
            inventory_y += 30
        
        # Bloque seleccionado
        pygame.draw.rect(screen, BLOCK_TYPES[selected_block]["color"], (WIDTH - 40, 10, 30, 30))
        pygame.draw.rect(screen, (255, 255, 255), (WIDTH - 40, 10, 30, 30), 2)
        
        # Actualizar pantalla
        pygame.display.flip()
        clock.tick(60)
    
    pygame.quit()

if __name__ == "__main__":
    main()
