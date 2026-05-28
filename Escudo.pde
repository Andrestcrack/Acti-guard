// Importa la clase Rectangle de Java.
// Se usa para crear el área de colisión del escudo.
import java.awt.Rectangle;

public class Escudo {

    public int x;
    public int y = 520;
    public int ancho = 100;
    public int alto = 20;

    // Actualiza la posición horizontal del escudo según la posición del mouse.
    public void setX(int mx) {
        // Centra el escudo respecto al mouse.
        this.x = constrain(mx - ancho/2, 0, width - ancho);  // evita que el escudo se salga de los límites de la pantalla.
    }

    // --- NUEVO: Actualiza la posición del escudo usando el joystick del control ---
    public void moverConControl(float inputX) {
        int velocidad = 15; // Puedes subir o bajar este número para ajustar la sensibilidad del joystick
        
        // inputX trae el valor del joystick (-1.0 a 1.0). Se multiplica por la velocidad.
        this.x += (int)(inputX * velocidad);
        
        // Alta Cohesión: Reutilizamos la lógica para evitar que el escudo salga de los límites
        this.x = constrain(this.x, 0, width - ancho);
    }

    // Dibuja el escudo en pantalla.
    public void dibujar() {
        if (imgEscudo != null) {
            image(imgEscudo, x, y, ancho, alto);
        } 
        else {
            fill(0, 0, 255);
            rect(x, y, ancho, alto, 10);
        }
    }

    // Area de colision del escudo
    public Rectangle getBounds() {
        return new Rectangle(x, y, ancho, alto);
    }
}
