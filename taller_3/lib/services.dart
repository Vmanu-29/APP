class FakeService {
  static Future<String> getData() async {
    print('Servicio: empezando delay');
    // Simula una llamada a red de 2.5s
    await Future.delayed(const Duration(milliseconds: 2500));
    print('Servicio: terminado delay');
    return 'Datos simulados: resultado OK (2.5s)';
  }
}
