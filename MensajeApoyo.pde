
//Clase hija de Mensaje
public class MensajeApoyo extends Mensaje {

    // Banco de frases constructivas que pueden aparecer en los mensajes de apoyo.
    String[] frasesApoyo = {
        "Me gusto tu comentario.",
        "Gracias por compartir.",
        "Excelente apreciacion.",
        "No coincido, pero respeto tu opinion.",
        "Tu idea me hizo pensar, gracias.",
        "Necesitamos mas personas asi.",
        "Tus captions son muy buenos.",
        "Admiro tu forma de expresarte.",
        "Tus aportes son importantes.",
        "Tus comentarios son interesantes.",
        "Tus criticas son constructivas, gracias.",
        "Tus consejos son excelentes.",
        "Buen trabajo, se nota tu esfuerzo.",
        "Me encantan tus aportes.",
        "Gracias por tu amabilidad."
    };
    
    // Recibe la posición del mensaje.
    // La frase se elige automáticamente desde el banco de frases de apoyo.
    public MensajeApoyo(int x, int y) { 
        super(x, y, 3, ""); 
        frase = obtenerFraseApoyo();
    }

    // Selecciona una frase aleatoria del banco de frases constructivas.
    String obtenerFraseApoyo() {
        int indice = int(random(frasesApoyo.length));
        return frasesApoyo[indice];
    }
    
    @Override
    public void mover() { 
        // Los mensajes de apoyo caen según su velocidad.
        y += velocidad; 
    }
    
    @Override
    public void dibujar() {
        // Dibuja el sprite de apoyo si la imagen existe.
        if (imgApoyo != null) {
            image(imgApoyo, x, y, tamano, tamano);
        } 
        
        // Si no se encuentra la imagen, dibuja un cuadro verde provisional.
        else {
            fill(0, 255, 0);
            rect(x, y, tamano, tamano, 5);
        }

        // Dibuja la frase debajo del mensaje.
        dibujarFrase();
    }
}
