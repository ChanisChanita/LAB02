// Pregunta 3: Anchelia

// Clase abstracta
abstract class Trabajador {
  String nombre;
  double salarioMensual;

  Trabajador({required this.nombre, required this.salarioMensual});

  // Método abstracto (obliga a las subclases a implementarlo)
  double calcularBonificacion();

  // Método común para mostrar datos
  void mostrarDatos() {
    print("Nombre: $nombre | Salario: S/ $salarioMensual");
  }
}

// Subclase: Administrador de Sistemas
class AdministradorSistemas extends Trabajador {
  AdministradorSistemas({required String nombre, required double salarioMensual})
      : super(nombre: nombre, salarioMensual: salarioMensual);

  @override
  double calcularBonificacion() {
    return salarioMensual * 0.18;
  }
}

// Subclase: Técnico de Soporte
class TecnicoSoporte extends Trabajador {
  TecnicoSoporte({required String nombre, required double salarioMensual})
      : super(nombre: nombre, salarioMensual: salarioMensual);

  @override
  double calcularBonificacion() {
    return salarioMensual * 0.10;
  }
}