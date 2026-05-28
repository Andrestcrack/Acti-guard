// Funciones generales de interfaz gráfica y elementos que se pueden reutilizar

boolean isMouseSobre(float x, float y, float w, float h) {
  // Devuelve true si el mouse está dentro del rectángulo del botón.
  return mouseX > x-w/2 && mouseX < x+w/2 && mouseY > y-h/2 && mouseY < y+h/2;
}

void dibujarBoton(float x, float y, String txt) {
  // Tamaño estándar de los botones.
  float w = 220;
  float h = 50;

  // Cambia el color si el mouse está encima del botón.
  fill(isMouseSobre(x, y, w, h) ? color(0, 200, 100) : color(0, 150, 255));

  // Dibuja el rectángulo del botón.
  rect(x - w/2, y - h/2, w, h, 10);

  // Dibuja el texto centrado dentro del botón.
  fill(255);
  textSize(20);
  textAlign(CENTER, CENTER);
  text(txt, x, y);
}
