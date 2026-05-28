public class MensajeOdio extends Mensaje {

    // Banco de frases negativas que pueden aparecer en los mensajes de odio.
    String[] frasesOdio = {
        "Eres un inutil.",
        "Nadie te quiere aqui.",
        "Que asco das.",
        "Mejor callate.",
        "Das pena ajena.",
        "Tus fotos dan vergüenza.",
        "Eres demasiado estupido.",
        "Deberias desaparecer.",
        "No le interesas a nadie",
        "Solo tu crees que eres importante.",
        "Menos mal que no todos piensan como tu.",
        "Tu contenido es irrelevante",
        "Tu seguridad inspira lastima.",
        "Menos mal eres lind@.",
        "Nada nuevo que aportar",
        "Nadie cree en ti",
        "Tu opinion no es relevante",
        "Das pena ajena",
        "Talento 0, actitud 1",
        "Tus ideas no van con tu cara",
        "No sabes de que hablas",
        "Multiplicate por 0",
        "Que estúpido eres",
        "Tu confianza es admirable...",
        "Eres especial... como todos los que piden atencion.",
        "Que bonito que lo intentes, lastima que no se te de.",
        "Me gusta tu seguridad, lastima que te equivoques.",
        "Se nota que te esforzaste... en parecer interesante.",
        "Que tierno que creas que tu opinion importa.",
        "Gracias por el dato, que no pedi.",
        "Siempre tan humilde...",
        "Aprende a escrbir",
        "Wow, al fin tienes razon...",
        "Que bien que participes, aunque no aportes nada.",
        "Que bien que a ti si te gusten tus publicaciones."
    };
    
    // Recibe la posición del mensaje.
    // La frase se elige automáticamente desde el banco de frases de odio.
    public MensajeOdio(int x, int y) { 
        super(x, y, 4, ""); 
        frase = obtenerFraseOdio();
    }

    // Selecciona una frase aleatoria del banco de frases negativas.
    String obtenerFraseOdio() {
        int indice = int(random(frasesOdio.length));
        return frasesOdio[indice];
    } 
    
    @Override
    public void mover() { 
        // Los mensajes de odio caen según su velocidad.
        y += velocidad; 
    }
    
    @Override
    public void dibujar() {
        // Dibuja el sprite de odio si la imagen existe.
        if (imgOdio != null) {
            image(imgOdio, x, y, tamano, tamano);
        } 
        
        // Si no se encuentra la imagen, dibuja un círculo rojo provisional.
        else {
            fill(255, 0, 0);
            ellipseMode(CORNER);
            ellipse(x, y, tamano, tamano);
        }

        // Dibuja la frase debajo del mensaje.
        dibujarFrase();
    }
}
