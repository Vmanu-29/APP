import 'dart:async';
import 'dart:isolate';
import 'package:flutter/material.dart';
import 'services.dart';
import 'heavy_worker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taller 3',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Taller 3'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Future'),
            Tab(text: 'Tiempo'),
            Tab(text: 'Isolate'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [FutureDemo(), TimerDemo(), IsolateDemo()],
      ),
    );
  }
}

//FUTURE
class FutureDemo extends StatefulWidget {
  const FutureDemo({super.key});

  @override
  State<FutureDemo> createState() => _FutureDemoState();
}

class _FutureDemoState extends State<FutureDemo> {
  String _status = 'Inactivo';
  String _result = '';

  Future<void> _fetch() async {
    setState(() {
      _status = 'Cargando...';
      _result = '';
    });

    print('Antes de llamar al servicio');
    try {
      final data = await FakeService.getData(); // espera sin bloquear la UI
      print('Esperando el servicio');
      setState(() {
        _status = 'Éxito';
        _result = data;
      });
    } catch (e) {
      setState(() {
        _status = 'Error';
        _result = e.toString();
      });
    }
    print('Después de procesar el resultado');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('Estado: $_status', style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 12),
          ElevatedButton(
              onPressed: _fetch, child: const Text('Obteniendo datos')),
          const SizedBox(height: 12),
          Text(_result, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}

//TIEMPO
class TimerDemo extends StatefulWidget {
  const TimerDemo({super.key});

  @override
  State<TimerDemo> createState() => _TimerDemoState();
}

class _TimerDemoState extends State<TimerDemo> {
  Timer? _timer;
  Duration _elapsed = Duration.zero;
  bool _running = false;

  void _start() {
    if (_running) return;
    print('Iniciar cronómetro');
    _running = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _elapsed += const Duration(seconds: 1);
      });
    });
  }

  void _pause() {
    if (!_running) return;
    print('Pausar cronómetro');
    _timer?.cancel();
    _timer = null;
    setState(() {
      _running = false;
    });
  }

  void _resume() {
    if (_running) return;
    print('Continuar cronómetro');
    _running = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _elapsed += const Duration(seconds: 1);
      });
    });
  }

  void _reset() {
    print('Reiniciar cronómetro');
    _timer?.cancel();
    _timer = null;
    setState(() {
      _elapsed = Duration.zero;
      _running = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatted(Duration d) {
    final mm = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '${d.inHours.toString().padLeft(2, '0')}:$mm:$ss';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _formatted(_elapsed),
            style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            children: [
              ElevatedButton(onPressed: _start, child: const Text('Iniciar')),
              ElevatedButton(onPressed: _pause, child: const Text('Pausar')),
              ElevatedButton(
                  onPressed: _resume, child: const Text('Continuar')),
              ElevatedButton(onPressed: _reset, child: const Text('Reiniciar')),
            ],
          ),
        ],
      ),
    );
  }
}

//ISOLAT
class IsolateDemo extends StatefulWidget {
  const IsolateDemo({super.key});

  @override
  State<IsolateDemo> createState() => _IsolateDemoState();
}

class _IsolateDemoState extends State<IsolateDemo> {
  String _status = 'Inactivo';
  String _result = '';
  ReceivePort? _receivePort;
  Isolate? _isolate;

  Future<void> _runHeavyTask() async {
    setState(() {
      _status = 'Ejecutando...';
      _result = '';
    });

    print('Preparando Puerto de recepción');
    _receivePort = ReceivePort();
    final completer = Completer<dynamic>();

    _receivePort!.listen((message) {
      print('Mensaje recibido del isolate: \$message');
      if (!completer.isCompleted) completer.complete(message);
    });

    // Spawn isolate
    final params = HeavyParams(
      limit: 200000000,
    ); //
    print('Spawn isolate');
    _isolate = await Isolate.spawn(heavyWorker, [
      _receivePort!.sendPort,
      params,
    ]);

    final r = await completer.future;

    setState(() {
      _status = 'Completado';
      _result = r.toString();
    });

    // limpieza
    _receivePort?.close();
    _isolate?.kill(priority: Isolate.immediate);
    _isolate = null;
    _receivePort = null;
  }

  @override
  void dispose() {
    _receivePort?.close();
    _isolate?.kill(priority: Isolate.immediate);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text('Estado: \$inactivo', style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _runHeavyTask,
            child: const Text('Ejecutar tarea pesada'),
          ),
          const SizedBox(height: 12),
          Expanded(child: SingleChildScrollView(child: Text(_result))),
        ],
      ),
    );
  }
}
