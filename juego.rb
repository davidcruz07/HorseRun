require 'gosu'

class MiJuego < Gosu::Window
  def initialize
    super 640, 480
    self.caption = "¡Esquiva los cuadros rojos! (+1 Enemigo cada 100 pts)"

    @fuente_ui = Gosu::Font.new(20)
    @fuente_game_over = Gosu::Font.new(40)

    reiniciar_juego
  end

  def reiniciar_juego
    # Jugador
    @x = 300
    @y = 200
    @tamano_jugador = 40
    @velocidad = 5

    # Moneda (Amarilla)
    @tamano_obj = 20
    generar_nueva_moneda

    # Enemigos iniciales (Comenzamos con 2 para dejar espacio)
    @enemigos = []
    2.times { agregar_nuevo_enemigo }

    # Control de puntuación y dificultad
    @puntuacion = 0
    @siguiente_umbral = 100 # Primer objetivo para agregar enemigo
    @game_over = false
  end

  # Crea un enemigo en una posición aleatoria lejos del jugador
  def agregar_nuevo_enemigo
    # Velocidades aleatorias entre -4 y 4 (evitando 0 para que no se quede quieto)
    vx = [rand(-4..-2), rand(2..4)].sample
    vy = [rand(-4..-2), rand(2..4)].sample

    @enemigos << {
      x: rand(0..(640 - @tamano_jugador)),
      y: rand(0..(480 - @tamano_jugador)),
      vx: vx,
      vy: vy
    }
  end

  def generar_nueva_moneda
    @moneda_x = rand(0..(640 - @tamano_obj))
    @moneda_y = rand(0..(480 - @tamano_obj))
  end

  def update
    return if @game_over

    # 1. Movimiento del Jugador
    @x -= @velocidad if Gosu.button_down?(Gosu::KB_LEFT)  && @x > 0
    @x += @velocidad if Gosu.button_down?(Gosu::KB_RIGHT) && @x < (640 - @tamano_jugador)
    @y -= @velocidad if Gosu.button_down?(Gosu::KB_UP)    && @y > 0
    @y += @velocidad if Gosu.button_down?(Gosu::KB_DOWN)  && @y < (480 - @tamano_jugador)

    # 2. Colisión con Moneda (Puntos)
    if colision?(@x, @y, @tamano_jugador, @moneda_x, @moneda_y, @tamano_obj)
      @puntuacion += 10
      generar_nueva_moneda

      # Verificar si alcanzamos el umbral para agregar otro enemigo
      if @puntuacion >= @siguiente_umbral
        agregar_nuevo_enemigo
        @siguiente_umbral += 100 # Fijar el siguiente objetivo (200, 300, etc.)
      end
    end

    # 3. Movimiento, Rebote y Colisión de Enemigos
    @enemigos.each do |e|
      # Mover
      e[:x] += e[:vx]
      e[:y] += e[:vy]

      # Rebotar en bordes
      e[:vx] *= -1 if e[:x] <= 0 || e[:x] >= (640 - @tamano_jugador)
      e[:vy] *= -1 if e[:y] <= 0 || e[:y] >= (480 - @tamano_jugador)

      # Verificar colisión con el jugador
      if colision?(@x, @y, @tamano_jugador, e[:x], e[:y], @tamano_jugador)
        @game_over = true
      end
    end
  end

  def colision?(x1, y1, t1, x2, y2, t2)
    x1 < x2 + t2 && x1 + t1 > x2 &&
    y1 < y2 + t2 && y1 + t1 > y2
  end

  def button_down(id)
    if id == Gosu::KB_R && @game_over
      reiniciar_juego
    end
  end

  def draw
    if @game_over
      # Pantalla Game Over
      Gosu.draw_rect(0, 0, 640, 480, Gosu::Color.rgba(0, 0, 0, 200))
      @fuente_game_over.draw_text("GAME OVER", 210, 150, 1, 1.0, 1.0, Gosu::Color::RED)
      @fuente_ui.draw_text("Puntuación Final: #{@puntuacion}", 240, 220, 1, 1.0, 1.0, Gosu::Color::WHITE)
      @fuente_ui.draw_text("Presiona 'R' para Reiniciar", 215, 270, 1, 1.0, 1.0, Gosu::Color::YELLOW)
    else
      # Dibujar Jugador
      Gosu.draw_rect(@x, @y, @tamano_jugador, @tamano_jugador, Gosu::Color::BLUE)

      # Dibujar Moneda
      Gosu.draw_rect(@moneda_x, @moneda_y, @tamano_obj, @tamano_obj, Gosu::Color::YELLOW)

      # Dibujar Enemigos
      @enemigos.each do |e|
        Gosu.draw_rect(e[:x], e[:y], @tamano_jugador, @tamano_jugador, Gosu::Color::RED)
      end

      # Interfaz de Usuario
      @fuente_ui.draw_text("Puntos: #{@puntuacion}", 10, 10, 1, 1.0, 1.0, Gosu::Color::GREEN)
      @fuente_ui.draw_text("Enemigos: #{@enemigos.size}", 500, 10, 1, 1.0, 1.0, Gosu::Color::RED)
    end
  end
end

MiJuego.new.show