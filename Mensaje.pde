import java.awt.Rectangle;

public abstract class Mensaje {

    // Posición del mensaje en pantalla.
    protected int x, y;

    // Velocidad vertical con la que cae el mensaje.
    protected int velocidad;

    // Frase que acompaña al mensaje.
    // Las clases hijas MensajeOdio y MensajeApoyo decidirán qué frase asignar.
    protected String frase;

    // Tamaño visual del sprite o figura del mensaje.
    protected int tamano = 35;

    public Mensaje(int x, int y, int v, String frase) {
        this.x = x; 
        this.y = y; 
        this.velocidad = v;
        this.frase = frase;
    }

    // Cada tipo de mensaje define cómo se mueve.
    public abstract void mover();

    // Cada tipo de mensaje define cómo se dibuja.
    public abstract void dibujar();

    // Dibuja la frase debajo del mensaje.
    // Esta función la pueden usar MensajeOdio y MensajeApoyo.
    protected void dibujarFrase() {
        // Si por algún motivo no hay frase, no se dibuja texto.
        if (frase == null || frase.length() == 0) {
            return;
        }

        textAlign(CENTER, CENTER);
        textSize(12);

        // Calcula el ancho de la caja según el texto.
        float anchoCaja = max(70, textWidth(frase) + 16);
        float altoCaja = 24;

        // Posición de la caja de texto debajo del sprite.
        float cajaX = x + tamano / 2;
        float cajaY = y + tamano + 16;

        // Fondo semitransparente para mejorar la lectura.
        fill(0, 170);
        rect(cajaX - anchoCaja / 2, cajaY - altoCaja / 2, anchoCaja, altoCaja, 8);

        // Texto de la frase.
        fill(255);
        text(frase, cajaX, cajaY);
    }
    
    // Área usada para detectar colisión con el escudo.
    // Se mantiene sobre el sprite, no sobre el texto.
    public Rectangle getBounds() { 
        return new Rectangle(x, y, tamano, tamano); 
    }

    // Indica si el mensaje ya salió por la parte inferior de la pantalla.
    public boolean salioDePantalla() {
        return y > height;
    }
}
