// Pregunta 2: Anchelia

class BicicletaSmart {
  String marca;
  String modelo;
  int anio;
  bool tieneGPS;
  bool tieneMonitorRitmo;

  // Constructor general
  BicicletaSmart({
    required this.marca,
    required this.modelo,
    required this.anio,
    required this.tieneGPS,
    required this.tieneMonitorRitmo,
  });

  // Constructor básico (sin GPS ni monitor de ritmo)
  BicicletaSmart.basica({
    required this.marca,
    required this.modelo,
    required this.anio,
  })  : tieneGPS = false,
        tieneMonitorRitmo = false;

  // Constructor premium (con GPS y monitor de ritmo)
  BicicletaSmart.premium({
    required this.marca,
    required this.modelo,
    required this.anio,
  })  : tieneGPS = true,
        tieneMonitorRitmo = true;

  // Método para mostrar la descripción
  void descripcion() {
    print("Bicicleta $marca $modelo ($anio) | GPS: $tieneGPS | Monitor ritmo: $tieneMonitorRitmo");
  }
}

void main() {
  print("===== Pregunta 2: Bicicletas Smart =====");

  // Crear una bicicleta básica
  var bici1 = BicicletaSmart.basica(
    marca: "Trek",
    modelo: "Alpha",
    anio: 2023,
  );

  // Crear una bicicleta premium
  var bici2 = BicicletaSmart.premium(
    marca: "Specialized",
    modelo: "Turbo",
    anio: 2024,
  );

  // Imprimir detalles
  bici1.descripcion();
  bici2.descripcion();
}