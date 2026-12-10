import pygame
import random
import math

# Inicializar pygame
pygame.init()

# Configuración de pantalla
WIDTH, HEIGHT = 800, 600
screen = pygame.display.set_mode((WIDTH, HEIGHT))
pygame.display.set_caption("Mini Terraria")

# Colores
BLACK = (0, 0, 0)
WHITE = (255, 255, 255)
BLUE = (0, 0, 255)
GREEN = (0, 255, 0)
BROWN = (139, 69, 19)
GRAY = (128, 128, 128)
DARK_GREEN = (0, 100, 0)
STONE_COLOR = (169, 169, 169)
DIRT_COLOR = (101, 67, 33)
GRASS_COLOR = (76, 154, 42)

# Tamaño de bloque y configuración del mundo
BLOCK_SIZE = 32
WORLD_WIDTH = 100  # bloques
WORLD_HEIGHT = 100  # bloques
GRAVITY = 0.5
JUMP_FORCE = 10
PLAYER_SPEED = 5

# Clase Jugador
class Player:
    def __init__(self, x, y):
        self.x = x
        self.y = y
        self.width = BLOCK_SIZE
        self.height = BLOCK_SIZE * 2
        self.vel_x = 0
        self.vel_y = 0
        self.jumping = False
        self.inventory = {
            "dirt": 0,
            "stone": 0,
            "wood": 0
        }
        self.selected_block = "dirt"
        self.on_ground = False
        self.color = BLUE
    
    def update(self, blocks):
        # Aplicar gravedad
        self.vel_y += GRAVITY
        
        # Mover en X
        self.x += self.vel_x
        
        # Comprobar colisiones en X
        for block in blocks:
            if self.collides_with(block):
                if self.vel_x > 0:
                    self.x = block.x - self.width
                elif self.vel_x < 0:
                    self.x = block.x + BLOCK_SIZE
                self.vel_x = 0
        
        # Mover en Y
        self.y += self.vel_y
        self.on_ground = False
        
        # Comprobar colisiones en Y
        for block in blocks:
            if self.collides_with(block):
                if self.vel_y > 0:
                    self.y = block.y - self.height
                    self.on_ground = True
                elif self.vel_y < 0:
                    self.y = block.y + BLOCK_SIZE
                self.vel_y = 0
        
        # Asegurarse de que el jugador no salga de los límites
        if self.x < 0:
            self.x = 0
        elif self.x > WORLD_WIDTH * BLOCK_SIZE - self.width:
            self.x = WORLD_WIDTH * BLOCK_SIZE - self.width
    
    def jump(self):
        if self.on_ground:
            self.vel_y = -JUMP_FORCE
            self.on_ground = False
    
    def collides_with(self, block):
        return (self.x < block.x + BLOCK_SIZE and
                self.x + self.width > block.x and
                self.y < block.y + BLOCK_SIZE and
                self.y + self.height > block.y)
    
    def draw(self, surface, camera_x, camera_y):
        pygame.draw.rect(surface, self.color, (self.x - camera_x, self.y - camera_y, self.width, self.height))

# Clase Bloque
class Block:
    def __init__(self, x, y, block_type):
        self.x = x
        self.y = y
        self.block_type = block_type
        
        # Definir color según tipo
        if block_type == "dirt":
            self.color = DIRT_COLOR
        elif block_type == "stone":
            self.color = STONE_COLOR
        elif block_type == "grass":
            self.color = GRASS_COLOR
        elif block_type == "wood":
            self.color = BROWN
        else:
            self.color = BLACK
    
    def draw(self, surface, camera_x, camera_y):
        if (self.x - camera_x >= -BLOCK_SIZE and self.x - camera_x <= WIDTH and
            self.y - camera_y >= -BLOCK_SIZE and self.y - camera_y <= HEIGHT):
            pygame.draw.rect(surface, self.color, (self.x - camera_x, self.y - camera_y, BLOCK_SIZE, BLOCK_SIZE))
            pygame.draw.rect(surface, BLACK, (self.x - camera_x, self.y - camera_y, BLOCK_SIZE, BLOCK_SIZE), 1)

# Generar mundo
def generate_world():
    blocks = []
    
    # Generar terreno
    ground_heights = [0] * WORLD_WIDTH
    ground_heights[0] = WORLD_HEIGHT // 2
    
    # Generar un terreno ondulado
    for i in range(1, WORLD_WIDTH):
        ground_heights[i] = ground_heights[i-1] + random.randint(-1, 1)
        if ground_heights[i] < WORLD_HEIGHT // 3:
            ground_heights[i] = WORLD_HEIGHT // 3
        elif ground_heights[i] > WORLD_HEIGHT // 1.5:
            ground_heights[i] = int(WORLD_HEIGHT // 1.5)
    
    # Crear bloques según la altura del terreno
    for x in range(WORLD_WIDTH):
        # Capa de hierba
        blocks.append(Block(x * BLOCK_SIZE, ground_heights[x] * BLOCK_SIZE, "grass"))
        
        # Capas de tierra
        for y in range(ground_heights[x] + 1, ground_heights[x] + 4):
            blocks.append(Block(x * BLOCK_SIZE, y * BLOCK_SIZE, "dirt"))
        
        # Capas de piedra
        for y in range(ground_heights[x] + 4, WORLD_HEIGHT):
            blocks.append(Block(x * BLOCK_SIZE, y * BLOCK_SIZE, "stone"))
    
    # Generar árboles
    for _ in range(10):
        tree_x = random.randint(5, WORLD_WIDTH - 5)
        tree_height = random.randint(4, 7)
        tree_y = ground_heights[tree_x] - 1
        
        # Tronco
        for y in range(tree_y - tree_height, tree_y):
            blocks.append(Block(tree_x * BLOCK_SIZE, y * BLOCK_SIZE, "wood"))
    
    return blocks

# Inicializar el juego
def main():
    clock = pygame.time.Clock()
    
    # Generar mundo y jugador
    blocks = generate_world()
    
    # Encontrar una posición adecuada para el jugador (sobre la tierra)
    spawn_x = WORLD_WIDTH // 2
    spawn_y = 0
    for block in blocks:
        if block.x // BLOCK_SIZE == spawn_x and block.block_type == "grass":
            spawn_y = block.y - BLOCK_SIZE * 2
            break
    
    player = Player(spawn_x * BLOCK_SIZE, spawn_y)
    
    # Variables para la cámara
    camera_x = 0
    camera_y = 0
    
    # Variables para minería/construcción
    mining = False
    building = False
    
    running = True
    while running:
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                running = False
                
            elif event.type == pygame.KEYDOWN:
                if event.key == pygame.K_SPACE:
                    player.jump()
                elif event.key == pygame.K_1:
                    player.selected_block = "dirt"
                elif event.key == pygame.K_2:
                    player.selected_block = "stone"
                elif event.key == pygame.K_3:
                    player.selected_block = "wood"
            
            elif event.type == pygame.MOUSEBUTTONDOWN:
                if event.button == 1:  # Botón izquierdo = minar
                    mining = True
                elif event.button == 3:  # Botón derecho = construir
                    building = True
            
            elif event.type == pygame.MOUSEBUTTONUP:
                if event.button == 1:
                    mining = False
                elif event.button == 3:
                    building = False
        
        # Movimiento del jugador
        keys = pygame.key.get_pressed()
        player.vel_x = 0
        if keys[pygame.K_LEFT] or keys[pygame.K_a]:
            player.vel_x = -PLAYER_SPEED
        if keys[pygame.K_RIGHT] or keys[pygame.K_d]:
            player.vel_x = PLAYER_SPEED
        
        # Actualizar jugador
        player.update(blocks)
        
        # Actualizar cámara para seguir al jugador
        camera_x = player.x - WIDTH // 2
        camera_y = player.y - HEIGHT // 2
        
        # Asegurarse de que la cámara no salga de los límites del mundo
        if camera_x < 0:
            camera_x = 0
        elif camera_x > WORLD_WIDTH * BLOCK_SIZE - WIDTH:
            camera_x = WORLD_WIDTH * BLOCK_SIZE - WIDTH
            
        if camera_y < 0:
            camera_y = 0
        elif camera_y > WORLD_HEIGHT * BLOCK_SIZE - HEIGHT:
            camera_y = WORLD_HEIGHT * BLOCK_SIZE - HEIGHT
        
        # Lógica de minería/construcción
        mouse_pos = pygame.mouse.get_pos()
        block_x = ((mouse_pos[0] + camera_x) // BLOCK_SIZE) * BLOCK_SIZE
        block_y = ((mouse_pos[1] + camera_y) // BLOCK_SIZE) * BLOCK_SIZE
        
        # Distancia entre el jugador y el bloque
        player_center_x = player.x + player.width // 2
        player_center_y = player.y + player.height // 2
        block_center_x = block_x + BLOCK_SIZE // 2
        block_center_y = block_y + BLOCK_SIZE // 2
        
        distance = math.sqrt((player_center_x - block_center_x)**2 + (player_center_y - block_center_y)**2)
        max_reach = BLOCK_SIZE * 5  # Alcance máximo de 5 bloques
        
        if distance <= max_reach:
            if mining:
                for block in blocks[:]:
                    if block.x == block_x and block.y == block_y:
                        player.inventory[block.block_type] = player.inventory.get(block.block_type, 0) + 1
                        blocks.remove(block)
                        break
            
            if building and player.inventory.get(player.selected_block, 0) > 0:
                # Verificar que no hay un bloque ya en esa posición
                block_exists = False
                for block in blocks:
                    if block.x == block_x and block.y == block_y:
                        block_exists = True
                        break
                
                # Verificar que no se construye encima del jugador
                player_blocks = []
                for y in range(int(player.y // BLOCK_SIZE), int((player.y + player.height) // BLOCK_SIZE) + 1):
                    for x in range(int(player.x // BLOCK_SIZE), int((player.x + player.width) // BLOCK_SIZE) + 1):
                        player_blocks.append((x * BLOCK_SIZE, y * BLOCK_SIZE))
                
                if not block_exists and (block_x, block_y) not in player_blocks:
                    blocks.append(Block(block_x, block_y, player.selected_block))
                    player.inventory[player.selected_block] -= 1
        
        # Dibujar
        screen.fill(BLACK)
        
        # Dibujar cielo
        pygame.draw.rect(screen, (135, 206, 235), (0, 0, WIDTH, HEIGHT))
        
        # Dibujar bloques
        for block in blocks:
            block.draw(screen, camera_x, camera_y)
        
        # Dibujar jugador
        player.draw(screen, camera_x, camera_y)
        
        # Dibujar UI
        pygame.draw.rect(screen, WHITE, (10, 10, 300, 60))
        font = pygame.font.SysFont(None, 24)
        
        # Mostrar inventario
        inventory_text = f"Inventario: Tierra: {player.inventory['dirt']} | Piedra: {player.inventory['stone']} | Madera: {player.inventory['wood']}"
        selected_text = f"Seleccionado: {player.selected_block}"
        
        inventory_render = font.render(inventory_text, True, BLACK)
        selected_render = font.render(selected_text, True, BLACK)
        
        screen.blit(inventory_render, (20, 15))
        screen.blit(selected_render, (20, 40))
        
        # Resaltar bloque seleccionado
        pygame.draw.rect(screen, (255, 255, 0), (block_x - camera_x, block_y - camera_y, BLOCK_SIZE, BLOCK_SIZE), 2)
        
        pygame.display.flip()
        clock.tick(60)
    
    pygame.quit()

if __name__ == "__main__":
    main()
