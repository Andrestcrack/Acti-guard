public class ListaMensajes {

    // Primer nodo de la lista enlazada.
    // Desde aquí se recorren todos los mensajes activos del juego.
    public NodoMensaje cabeza;

    // Agrega un nuevo mensaje al final de la lista.
    public void agregar(Mensaje m) {
        NodoMensaje nuevo = new NodoMensaje(m);

        // Si la lista está vacía, el nuevo nodo será la cabeza.
        if (cabeza == null) {
            cabeza = nuevo;
        } 
        
        // Si ya hay mensajes, se recorre la lista hasta el último nodo.
        else {
            NodoMensaje temp = cabeza;

            while (temp.siguiente != null) {
                temp = temp.siguiente;
            }

            // Se conecta el último nodo con el nuevo mensaje.
            temp.siguiente = nuevo;
        }
    }
}
