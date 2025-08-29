// main.dart

// Definición de la clase base Drone
class Drone {
  final String id;
  final double capacidadCargaKg;
  final int autonomiaMin;

  // Constructor
  Drone({
    required this.id,
    required this.capacidadCargaKg,
    required this.autonomiaMin,
  });

  // Método para mostrar información del dron
  void mostrarFicha() {
    print('Drone[$id] | carga: ${capacidadCargaKg} kg | autonomía: ${autonomiaMin} min');
  }
}

// Definición de la subclase DroneMaritimo
class DroneMaritimo extends Drone {
  final int resistenciaCorrosion;

  // Constructor
  DroneMaritimo({
    required String id,
    required double capacidadCargaKg,
    required int autonomiaMin,
    required this.resistenciaCorrosion,
  }) : super(
          id: id,
          capacidadCargaKg: capacidadCargaKg,
          autonomiaMin: autonomiaMin,
        );

  // Sobrescribir mostrarFicha()
  @override
  void mostrarFicha() {
    print('DroneMarítimo[$id] | carga: ${capacidadCargaKg} kg | autonomía: ${autonomiaMin} min | corrosión: $resistenciaCorrosion/10');
  }
}

// Función principal
void main() {
  // Crear un objeto Drone
  var d1 = Drone(id: 'D-001', capacidadCargaKg: 5.5, autonomiaMin: 25);

  // Crear un objeto DroneMaritimo
  var dm1 = DroneMaritimo(
    id: 'M-101',
    capacidadCargaKg: 3.0,
    autonomiaMin: 40,
    resistenciaCorrosion: 8,
  );

  // Mostrar la información
  d1.mostrarFicha();
  dm1.mostrarFicha();
}