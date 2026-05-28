// Componentes audiovisuales del juego.
// Esta pestaña administra imágenes, música y efectos de sonido.

// Imágenes del juego
PImage imgFondo, imgEscudo, imgOdio, imgApoyo, imgLogo;

// Sonidos del juego
SoundFile musicaFondo;
SoundFile sonidoColision;
SoundFile sonidoGameOver;

// Verifica si la musica de fondo suena sin sobreponerse
boolean musicaActiva = false;


// Carga todas las imágenes y sonidos del juego.
void cargarComponentesAudiovisuales() {
  // Carga de imágenes del juego.
  imgFondo = loadImage("fondo.png");
  imgEscudo = loadImage("escudo_sprite.png");
  imgOdio = loadImage("odio_sprite.png");
  imgApoyo = loadImage("apoyo_sprite.png");
  imgLogo = loadImage("logo.png");

  // Carga de sonidos del juego.
  musicaFondo = new SoundFile(this, "musica_fondo.mp3");
  sonidoColision = new SoundFile(this, "colision.mp3");
  sonidoGameOver = new SoundFile(this, "game_over.mp3");
}


// Dibuja el fondo general del juego.
void dibujarFondoJuego() {
  background(240);

  // Dibuja la imagen de fondo si fue cargada correctamente.
  if (imgFondo != null) {
    image(imgFondo, 0, 0, width, height);
  }
}


// Reproduce la música en bucle si no se ha activado.
void reproducirMusicaFondo() {
  if (musicaFondo != null && !musicaActiva) {
    musicaFondo.loop();
    musicaActiva = true;
  }
}


// Detiene la música de fondo si está sonando.
void detenerMusicaFondo() {
  if (musicaFondo != null && musicaActiva) {
    musicaFondo.stop();
    musicaActiva = false;
  }
}


// Reproduce el efecto de sonido de colisión.
void reproducirSonidoColision() {
  if (sonidoColision != null) {
    sonidoColision.stop();
    sonidoColision.play();
  }
}


// Reproduce el sonido de game over.
void reproducirSonidoGameOver() {
  if (sonidoGameOver != null) {
    sonidoGameOver.stop();
    sonidoGameOver.play();
  }
}
