import pygame

import random

import sys
 
# 1. Inicialización de Pygame

pygame.init()
 
# 2. Configuración de la pantalla

ANCHO = 800

ALTO = 600

pantalla = pygame.display.set_mode((ANCHO, ALTO))

pygame.display.set_caption("Esquiva los Obstáculos")
 
# 3. Definición de colores (RGB)

BLANCO = (255, 255, 255)

AZUL = (0, 0, 255)

ROJO = (255, 0, 0)
 
# 4. Configuración del Jugador

jugador_ancho = 50

jugador_alto = 50

jugador_x = ANCHO // 2

jugador_y = ALTO - jugador_alto - 10

jugador_velocidad = 8
 
# 5. Configuración del Obstáculo

obstaculo_ancho = 50

obstaculo_alto = 50

obstaculo_x = random.randint(0, ANCHO - obstaculo_ancho)

obstaculo_y = -obstaculo_alto

obstaculo_velocidad = 7
 
# 6. Reloj para controlar los FPS

reloj = pygame.time.Clock()

puntuacion = 0
 
# 7. Bucle Principal del Juego

ejecutando = True

while ejecutando:

    # Control de FPS (60 cuadros por segundo)

    reloj.tick(60)

    # Manejo de eventos (Cerrar el juego)

    for evento in pygame.event.get():

        if evento.type == pygame.QUIT:

            ejecutando = False
 
    # Captura de teclas presionadas

    teclas = pygame.key.get_pressed()

    if teclas[pygame.K_LEFT] and jugador_x > 0:

        jugador_x -= jugador_velocidad

    if teclas[pygame.K_RIGHT] and jugador_x < ANCHO - jugador_ancho:

        jugador_x += jugador_velocidad
 
    # Movimiento del obstáculo

    obstaculo_y += obstaculo_velocidad
 
    # Reiniciar obstáculo si sale de la pantalla

    if obstaculo_y > ALTO:

        obstaculo_y = -obstaculo_alto

        obstaculo_x = random.randint(0, ANCHO - obstaculo_ancho)

        puntuacion += 1

        # Aumentar velocidad gradualmente para mayor dificultad

        obstaculo_velocidad += 0.5
 
    # Lógica de Colisiones (Hitboxes)

    rect_jugador = pygame.Rect(jugador_x, jugador_y, jugador_ancho, jugador_alto)

    rect_obstaculo = pygame.Rect(obstaculo_x, obstaculo_y, obstaculo_ancho, obstaculo_alto)

    if rect_jugador.colliderect(rect_obstaculo):

        print(f"¡Game Over! Puntuación final: {puntuacion}")

        ejecutando = False
 
    # Dibujo en pantalla

    pantalla.fill(BLANCO)  # Limpiar fondo

    # Dibujar entidades

    pygame.draw.rect(pantalla, AZUL, rect_jugador)

    pygame.draw.rect(pantalla, ROJO, rect_obstaculo)
 
    # Actualizar gráficos

    pygame.display.flip()
 
# Salida limpia del sistema

pygame.quit()

sys.exit()

 