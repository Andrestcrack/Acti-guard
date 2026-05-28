// LeaderBoard
// Esta pestaña administra los mejores puntajes y el nombre del jugador.

// Arreglo que guarda los 5 mejores puntajes del leaderboard.
Registro[] leaderboard = new Registro[5];

// Nombre que el jugador escribe cuando logra un puntaje mayor que cero.
String nombreActual = "";


// Carga los puntajes guardados desde el archivo data/puntajes.txt.
void cargarLeaderboard() {
  // Inicializa el leaderboard con valores vacíos por defecto.
  for (int i = 0; i < 5; i++) {
    leaderboard[i] = new Registro("---", 0);
  }
  
  // Carga las líneas del archivo de puntajes.
  String[] lineas = loadStrings("data/puntajes.txt");

  // Si el archivo existe, lee máximo 5 registros.
  if (lineas != null) {
    for (int i = 0; i < lineas.length && i < 5; i++) {
      // Cada línea debe tener formato: nombre,puntaje
      String[] partes = split(lineas[i], ","); 

      // Valida que la línea tenga nombre y puntaje.
      if (partes.length == 2) {
        leaderboard[i] = new Registro(partes[0], int(partes[1]));
      }
    }
  }
}


// Procesa un nuevo puntaje, lo ordena y actualiza el archivo.
void procesarNuevoPuntaje(String nombre, int p) {
  // Crea un arreglo temporal con espacio para los 5 puntajes actuales
  // más el nuevo puntaje del jugador.
  Registro[] temp = new Registro[6];

  // Copia los puntajes existentes al arreglo temporal.
  for (int i = 0; i < 5; i++) {
    temp[i] = leaderboard[i];
  }

  // Agrega el nuevo puntaje en la última posición.
  temp[5] = new Registro(nombre, p);

  // Ordena los puntajes de mayor a menor.
  for (int i = 0; i < 6; i++) {
    for (int j = 0; j < 5 - i; j++) {
      if (temp[j].puntaje < temp[j+1].puntaje) {
        Registro aux = temp[j];
        temp[j] = temp[j+1];
        temp[j+1] = aux;
      }
    }
  }

  // Guarda solo los 5 mejores puntajes.
  String[] lineasAGuardar = new String[5];

  for (int i = 0; i < 5; i++) {
    leaderboard[i] = temp[i];
    lineasAGuardar[i] = leaderboard[i].nombre + "," + leaderboard[i].puntaje;
  }

  // Escribe el leaderboard actualizado en el archivo de texto.
  saveStrings("data/puntajes.txt", lineasAGuardar);
}
