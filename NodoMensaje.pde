public class NodoMensaje {

    // Mensaje guardado dentro del nodo.
    public Mensaje dato;

    // Referencia al siguiente nodo de la lista.
    public NodoMensaje siguiente;

    // Constructor del nodo.
    public NodoMensaje(Mensaje m) {
        this.dato = m;
        this.siguiente = null;
    }
}
