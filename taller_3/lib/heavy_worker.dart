import 'dart:isolate';

class HeavyParams {
  final int limit;
  HeavyParams({required this.limit});
}

void heavyWorker(List<dynamic> args) {
  final SendPort send = args[0] as SendPort;
  final HeavyParams params = args[1] as HeavyParams;

  final int limit = params.limit;
  print('Isolate: empezando trabajo pesado hasta \$limit');

  // Ejemplo: suma de enteros hasta limit (CPU bound)
  BigInt sum = BigInt.zero;
  for (int i = 0; i < limit; i++) {
    sum += BigInt.from(i);
    // opcional: reducir trabajo intermedio para evidencias
    if (i % 50000000 == 0 && i != 0) {
      print('Isolate: progreso \$i');
    }
  }

  print('Isolate: terminado, enviando resultado');
  send.send('Suma hasta \$limit = \$sum');
}
