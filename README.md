# Acti-guard
Simulador interactivo con enfoque en prevención del ciberacoso, desarrollado en Java aplicando patrones de diseño POO
# 🛡️ Acti-Guard: Motor Gráfico y Simulador
**Siren System Studios** Simulador interactivo desarrollado en **Java (Processing)** diseñado para transformar al usuario de un espectador pasivo a un defensor activo contra el ciberacoso. El proyecto destaca por la implementación de **estructuras de datos dinámicas**, **patrones de diseño arquitectónicos** y una estricta aplicación de la **Programación Orientada a Objetos (POO)**.

---

## ⚙️ Arquitectura y Patrones de Diseño (POO)

El motor principal del simulador fue construido evitando el acoplamiento y priorizando la alta cohesión mediante la aplicación de patrones formales:

* **Patrón Estado (State FSM):** El ciclo principal de ejecución aísla los cálculos matemáticos de colisión gestionando las transiciones entre el Menú, el Modo Juego, y las variantes de Game Over (interceptar un apoyo o perder las 3 vidas).
* **Método Plantilla (Template Method):** Implementado en la jerarquía polimórfica de entidades. La superclase abstracta `Mensaje` define el esqueleto estructural y espacial (ej. `salioDePantalla()`, `dibujarFrase()`), delegando el renderizado visual dinámico a las subclases `MensajeOdio` y `MensajeApoyo`.
* **Polimorfismo en Tiempo de Ejecución:** El motor principal recorre las estructuras dinámicas invocando actualizaciones visuales sin necesidad de evaluar el tipo de objeto mediante condicionales.

## 🧠 Gestión Manual de Memoria a 60 FPS
Para garantizar la estabilidad de los fotogramas y prevenir fugas de memoria (*Memory Leaks*), se descartó el uso de colecciones estáticas como `ArrayList`. 

En su lugar, se implementó una **Lista Enlazada Simple propia**. Al detectar una colisión, el motor matemático ejecuta un puenteo de referencias de punteros en `O(1)`:
```java
anterior.siguiente = actual.siguiente;
