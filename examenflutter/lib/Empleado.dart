/*Crea varias instancias de la clase Persona utilizando los diferentes constructores y llama al
método mostrarInfo para imprimir la información.
Parte 2: Creación de herencia
3. Clase Empleado (hereda de Persona):
Crea una clase Empleado que herede de Persona. La clase Empleado debe

agregar las siguientes propiedades y métodos:
○ puesto (String)
○ salario (double)
○ Un constructor que reciba nombre, edad, puesto y salario.
○ Un método mostrarDetalles() que imprima toda la información (nombre,
edad, puesto y salario).
○ Un método tipoSalario () que en función del salario devuelva si es bajo,
medio o alto. (bajo <1200, medio < 1700, alto >1700)
Parte 3: Herencia con métodos sobrescritos

5. Sobrescritura de métodos:
Modifica la clase Empleado para sobrescribir el método mostrarInfo() de la clase
Persona.
Este nuevo método sobrescrito debe:
● Llamar al método original de la superclase (super.mostrarInfo()) para mostrar
nombre y edad. Debe mostrar por consola: Nombre: Lucía, Edad: 29
● Añadir la información del puesto y del salario.
● Incluir también el resultado de tipoSalario() para mostrar si el salario es bajo,
medio o alto.
Debe mostrar por consola: Puesto: Programadora, Salario: 2500.0, Tipo de salario:
alto
*/
import 'Persona.dart';

class Empleado extends Persona {
  String puesto;
  double salario;

  // Constructor
  Empleado(String nombre, int edad, this.puesto, this.salario)
    : super.named(nombre, edad);

  // Método mostrarDetalles
  void mostrarDetalles() {
    print("Nombre: $nombre, Edad: $edad, Puesto: $puesto, Salario: $salario");
  }

  // Método tipoSalario
  String tipoSalario() {
    if (salario < 1200) {
      return "bajo";
    } else if (salario < 1700) {
      return "medio";
    } else {
      return "alto";
    }
  }
  // Sobrescribir método mostrarInfo

  void MostrarInfo() {
    super.mostrarDetalles();
    print(
      "Puesto: $puesto, Salario: $salario, Tipo de salario: ${tipoSalario()}",
    );
  }
}
