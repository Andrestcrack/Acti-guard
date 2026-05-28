// Libreria de sonido importada
import processing.sound.*;

// --- NUEVO: Librerías para el control de Xbox (Game Control Plus) ---
import org.gamecontrolplus.*;
import net.java.games.input.*;


// Variables glbales

// --- NUEVO: Variables del control ---
ControlIO control;
ControlDevice controlXbox;

// Lista enlazada que guarda todos los mensajes que están cayendo en pantalla.
ListaMensajes mensajes;

// Objeto escudo que controla el jugador con el mouse o control.
Escudo escudo;

// Puntaje actual del jugador durante la partida.
int puntaje = 0;

// Cantidad de vidas del jugador.
// Se pierde una vida cada vez que un MensajeOdio sale sin ser bloqueado.
int vidas = 3;

// Guarda el motivo por el cual terminó la partida.
// 0 = sin motivo definido
// 1 = se interceptó un mensaje de apoyo
// 2 = se acabaron las vidas
int motivoGameOver = 0;

// Variable que indica en qué pantalla o estado está el juego.
// 0 = pantalla de inicio
// 1 = pantalla de controles
// 2 = modo juego
// 3 = pantalla final / game over
// 4 = pantalla de registro de nombre
int estado = 0; 


// Configuracion del juego

void setup() {
  // Define el tamaño de la ventana del juego.
  size(800, 600);
  surface.setTitle("Acti-Guard");

  // --- NUEVO: Inicializar la lectura de controles con solución de bug ---
  control = ControlIO.getInstance(this);

  // Buscar automáticamente el primer control tipo Gamepad conectado
  for (ControlDevice dev : control.getDevices()) {
    if (dev.getTypeName().toLowerCase().contains("gamepad")) {
      // Usamos getDevice() con el nombre para esquivar el bug del .open() en Processing 4.4.10
      controlXbox = control.getDevice(dev.getName()); 
      break;
    }
  }
  // ----------------------------------------------------------------------

  // Carga los puntajes guardados antes de mostrar el menú.
  cargarLeaderboard(); 

  // Inicializa los objetos principales del juego.
  resetJuego();
  
  // Carga imágenes, música y efectos de sonido.
  cargarComponentesAudiovisuales();
  
  // Inicia la música de fondo desde el comienzo del programa.
  reproducirMusicaFondo();
}


// Bucle principal del juego

void draw() {
  dibujarFondoJuego();

  // Dependiendo del estado , muestra la pantalla correspondiente.
  switch(estado) {
    case 0: 
      pantallaInicio(); 
      break;

    case 1: 
      pantallaControles(); 
      break;

    case 2: 
      modoJuego(); 
      break;

    case 3: 
      pantallaFinal(); 
      break;

    case 4: 
      pantallaRegistro(); 
      break;
  }
}


// Reinicio de la partida

void resetJuego() {
  // Crea una nueva lista vacía de mensajes.
  mensajes = new ListaMensajes();

  // Crea un nuevo escudo para el jugador.
  escudo = new Escudo();

  // Reinicia el puntaje.
  puntaje = 0;

  // Reinicia las vidas del jugador.
  vidas = 3;

  // Reinicia el motivo del game over.
  motivoGameOver = 0;

  // Limpia el nombre escrito por el jugador.
  nombreActual = "";
}


// Funciones de finalizacion de partida

void terminarPartida() {
  // Detiene la música y reproduce el sonido de game over.
  detenerMusicaFondo();
  reproducirSonidoGameOver();

  // Siempre muestra primero la pantalla de Game Over.
  estado = 3;
}


// Pantalla de inicio

void pantallaInicio() {
  fill(0, 100, 200, 150);
  rect(100, 15, 600, 570, 20); 
  
  // Dibuja el logo.
  if (imgLogo != null) {
    image(imgLogo, width/2 - 160, 10, 320, 320); 
  }
  
  textAlign(CENTER);
  
  // Título del leaderboard.
  fill(255, 215, 0); 
  textSize(32); 
  text("--- TOP AGENTES ---", width/2, 330);
  
  // Muestra los 3 mejores puntajes en pantalla.
  textSize(26); 
  fill(255);

  for(int i = 0; i < 3; i++) { 
    text((i+1) + ". " + leaderboard[i].nombre + " - " + leaderboard[i].puntaje + " pts", width/2, 370 + (i*35));
  }
  
  // Botones del menú principal.
  dibujarBoton(width/2, 490, "JUGAR");
  dibujarBoton(width/2, 550, "CONTROLES");
}


// Pantalla de controles

void pantallaControles() {
  // Dibuja el panel de instrucciones.
  fill(0, 50, 100, 200);
  rect(100, 50, 600, 500, 20);
  
  // Título de la pantalla.
  fill(255);
  textSize(30);
  textAlign(CENTER);
  text("CÓMO ACTUAR", width/2, 100);
  
  // Lista de instrucciones.
  textSize(18);
  textAlign(LEFT);
  // --- NUEVO: Instrucción actualizada para incluir el control de Xbox ---
  text("1. Mueve el ratón o el Joystick (Xbox) para mover el escudo.", 150, 150);
  text("2. Bloquea los mensajes ROJOS (Odio) para sumar +10.", 150, 185);
  text("3. Deja pasar los mensajes VERDES (Apoyo).", 150, 220);

  // Explicación del sistema de vidas.
  fill(255);
  text("4. Empiezas con 3 vidas.", 150, 255);
  text("5. Si dejas pasar un mensaje ROJO (Odio), pierdes 1 vida.", 150, 290);
  text("6. Si tus vidas llegan a 0, termina la partida.", 150, 325);
  
  // Advertencia principal del juego.
  fill(255, 50, 50); 
  text("7. ¡SI BLOQUEAS UN MENSAJE DE APOYO, PIERDES INMEDIATAMENTE!", 150, 370);
  
  // Botón para volver al menú.
  textAlign(CENTER);
  dibujarBoton(width/2, 480, "VOLVER");
}


// Modo juego

void modoJuego() {
  // --- NUEVO: Mover el escudo según el dispositivo disponible ---
  if (controlXbox != null) {
    // El índice 0 suele corresponder al eje X del joystick izquierdo
    float stickX = controlXbox.getSlider(0).getValue(); 
    
    // Zona muerta (Deadzone): evita que el escudo se mueva si el joystick está en reposo
    if (abs(stickX) > 0.15) {
      escudo.moverConControl(stickX);
    }
  } else {
    // Plan B de respaldo por si el control falla o no está conectado
    escudo.setX(mouseX);
  }
  // --------------------------------------------------------------
  
  // Genera nuevos mensajes de forma aleatoria.
  // Mientras menor sea el número 3, menos mensajes aparecerán.
  if (random(100) < 3) {
    int xPos = int(random(30, width - 30));

    // 60% de probabilidad de crear un mensaje de odio.
    // La frase se asigna dentro de la clase MensajeOdio.
    if (random(1) < 0.6) {
      mensajes.agregar(new MensajeOdio(xPos, -30));
    } 
    // 40% de probabilidad de crear un mensaje de apoyo.
    // La frase se asigna dentro de la clase MensajeApoyo.
    else {
      mensajes.agregar(new MensajeApoyo(xPos, -30));
    }
  }

  // Variables para recorrer la lista enlazada de mensajes.
  NodoMensaje actual = mensajes.cabeza;
  NodoMensaje anterior = null;

  // Recorre todos los mensajes activos en pantalla.
  while (actual != null) {
    Mensaje m = actual.dato;

    // Mueve el mensaje hacia abajo.
    m.mover();
    
    // Revisa si el mensaje chocó con el escudo.
    boolean colision = m.getBounds().intersects(escudo.getBounds());

    // Revisa si el mensaje salió de la pantalla.
    boolean salio = m.salioDePantalla();

    // Si hubo colisión o el mensaje salió, debe eliminarse de la lista.
    if (colision || salio) {
      if (colision) {

        // Caso correcto: bloquear un mensaje de odio suma puntos.
        if (m instanceof MensajeOdio) {
          reproducirSonidoColision();
          puntaje += 10;
        } 
        
        // Caso incorrecto: bloquear un mensaje de apoyo termina la partida.
        else {
          motivoGameOver = 1;
          terminarPartida();
        }
      }

      // Si un mensaje de odio sale de la pantalla sin ser interceptado,
      // el jugador pierde una vida.
      if (salio && m instanceof MensajeOdio) {
        vidas--;

        // Si las vidas llegan a cero, termina la partida.
        if (vidas <= 0) {
          vidas = 0;
          motivoGameOver = 2;
          terminarPartida();
        }
      }

      // Elimina el nodo actual de la lista enlazada.
      if (anterior == null) {
        mensajes.cabeza = actual.siguiente;
      } 
      else {
        anterior.siguiente = actual.siguiente;
      }

      // Avanza al siguiente nodo.
      actual = actual.siguiente;
    } 
    
    // Si el mensaje sigue activo, se dibuja y se avanza.
    else {
      m.dibujar();
      anterior = actual;
      actual = actual.siguiente;
    }
  }

  // Dibuja el escudo después de dibujar los mensajes.
  escudo.dibujar();
  
  // Dibuja el cuadro del puntaje.
  fill(0, 150);
  rect(10, 10, 230, 70, 10);

  // Dibuja el texto del puntaje.
  fill(255);
  textSize(20);
  textAlign(LEFT);
  text("Score: " + puntaje, 25, 38);

  // Dibuja el contador de vidas.
  text("Vidas: " + vidas, 25, 65);
}


// Pantalla de registro

void pantallaRegistro() {
  background(0, 50, 100);
  textAlign(CENTER);
  
  // Título de fin de partida.
  fill(255, 215, 0);
  textSize(40);
  text("¡FIN DE LA PARTIDA!", width/2, 200);
  
  // Muestra el puntaje obtenido.
  fill(255);
  textSize(24);
  text("Puntaje logrado: " + puntaje, width/2, 250);
  text("Ingresa tu nombre de agente:", width/2, 300);
  
  // Caja visual donde se escribe el nombre.
  fill(0, 150);
  stroke(255);
  strokeWeight(2);
  rect(width/2 - 150, 330, 300, 50, 10);
  noStroke();
  
  // Muestra el nombre escrito y un cursor parpadeante.
  fill(255);
  textSize(30);
  text(nombreActual + (frameCount % 60 < 30 ? "_" : ""), width/2, 365); 
  
  // Instrucción para guardar.
  textSize(18);
  text("Presiona ENTER para guardar", width/2, 430);
}


// Pantalla Game Over

void pantallaFinal() {
  background(0, 0, 50);
  textAlign(CENTER);
  
  // Texto principal de game over.
  fill(255, 0, 0);
  textSize(60);
  text("GAME OVER", width/2, height/2 - 70);

  // Mensaje que explica por qué terminó la partida.
  fill(255);
  textSize(24);

  if (motivoGameOver == 1) {
    text("Interceptaste un mensaje de apoyo.", width/2, height/2 - 15);
    text("Recuerda dejar pasar los mensajes constructivos.", width/2, height/2 + 15);
  } 
  else if (motivoGameOver == 2) {
    text("Se acabaron tus vidas.", width/2, height/2 - 15);
    text("Recuerda bloquear los mensajes de odio.", width/2, height/2 + 15);
  } 
  else {
    text("La partida ha terminado.", width/2, height/2);
  }

  // Puntaje final.
  fill(255);
  textSize(30);
  text("Puntaje Final: " + puntaje, width/2, height/2 + 70);
  
  // Si hay puntaje, permite pasar al registro.
  // Si no hay puntaje, permite volver al menú.
  if (puntaje > 0) {
    dibujarBoton(width/2, height/2 + 145, "REGISTRAR");
  } else {
    dibujarBoton(width/2, height/2 + 145, "MENÚ PRINCIPAL");
  }
}


// Control de botones con el mouse

void mouseReleased() {
  // Acciones del mouse en la pantalla de inicio.
  if (estado == 0) { 
    
    // Botón JUGAR.
    if (isMouseSobre(width/2, 490, 220, 50)) { 
      resetJuego();
      reproducirMusicaFondo();
      estado = 2;
    } 

    // Botón CONTROLES.
    if (isMouseSobre(width/2, 550, 220, 50)) {
      estado = 1;
    } 
  } 

  // Acciones del mouse en la pantalla de controles.
  else if (estado == 1) { 
    if (isMouseSobre(width/2, 480, 220, 50)) {
      estado = 0;
    } 
  } 

  // Acciones del mouse en la pantalla final.
  else if (estado == 3) { 
    if (isMouseSobre(width/2, height/2 + 145, 220, 50)) {
      if (puntaje > 0) {
        estado = 4;
      } else {
        reproducirMusicaFondo();
        estado = 0;
      }
    } 
  }
}


// Controles de teclado

void keyPressed() {
  // Solo se escribe el nombre en la pantalla de registro.
  if (estado == 4) {
    if (key == BACKSPACE && nombreActual.length() > 0) {
      nombreActual = nombreActual.substring(0, nombreActual.length() - 1);
    } 
    else if (key == ENTER || key == RETURN) {
      if (nombreActual.trim().length() == 0) {
        nombreActual = "Anonimo";
      }

      procesarNuevoPuntaje(nombreActual, puntaje);

      estado = 0;
      reproducirMusicaFondo();
    } 
    else if ((key >= 'A' && key <= 'Z') || 
             (key >= 'a' && key <= 'z') || 
             (key >= '0' && key <= '9')) {
      if (nombreActual.length() < 12) {
        nombreActual += key;
      }
    }
  }
}
