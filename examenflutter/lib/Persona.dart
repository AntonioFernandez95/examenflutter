/*Parte 1: Crear clases con diferentes tipos de constructores
1. Clase Persona:
Crea una clase llamada Persona que tenga las siguientes propiedades:
○ nombre (String)
○ edad (int)
2. La clase debe tener:
○ Un constructor nombrado que reciba nombre y edad como parámetros.
○ Un constructor por defecto que asigne valores predeterminados a nombre
y edad (por ejemplo, nombre = "Desconocido" y edad = 0).
○ Un constructor de fábrica que cree una instancia de Persona solo si la
edad es mayor a 0. */

class Persona {
  String nombre;
  int edad;

  // Constructor nombrado
  Persona.named(this.nombre, this.edad);

  // Constructor por defecto
  Persona() : nombre = "Desconocido", edad = 0;

  // Constructor de fábrica
  factory Persona.factory(String nombre, int edad) {
    if (edad > 0) {
      return Persona.named(nombre, edad);
    } else {
      print("La edad debe ser mayor a 0");
      return Persona();
    }
  }
  // Método mostrarInfo
  void mostrarDetalles() {
    print("Nombre: $nombre, Edad: $edad");
  }
}
