import 'package:flutter/material.dart';
import '../models/universidad.dart';
import '../services/firestore_service.dart';

class FormUniversidadScreen extends StatefulWidget {
  const FormUniversidadScreen({super.key, this.universidad});

  final Universidad? universidad; // si viene, será edición

  @override
  State<FormUniversidadScreen> createState() => _FormUniversidadScreenState();
}

class _FormUniversidadScreenState extends State<FormUniversidadScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nitCtrl = TextEditingController();
  final _nombreCtrl = TextEditingController();
  final _direccionCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _paginaCtrl = TextEditingController();
  final FirestoreService _fs = FirestoreService();
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    if (widget.universidad != null) {
      _nitCtrl.text = widget.universidad!.nit;
      _nombreCtrl.text = widget.universidad!.nombre;
      _direccionCtrl.text = widget.universidad!.direccion;
      _telefonoCtrl.text = widget.universidad!.telefono;
      _paginaCtrl.text = widget.universidad!.paginaWeb;
    }
  }

  @override
  void dispose() {
    _nitCtrl.dispose();
    _nombreCtrl.dispose();
    _direccionCtrl.dispose();
    _telefonoCtrl.dispose();
    _paginaCtrl.dispose();
    super.dispose();
  }

  String? _validarUrl(String? value) {
    if (value == null || value.trim().isEmpty) return 'Campo requerido';
    final uri = Uri.tryParse(value.trim());
    if (uri == null || !(uri.isScheme('http') || uri.isScheme('https'))) {
      return 'Ingrese una URL válida (http/https)';
    }
    return null;
  }

  void _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final u = Universidad(
      id: widget.universidad?.id ?? '',
      nit: _nitCtrl.text.trim(),
      nombre: _nombreCtrl.text.trim(),
      direccion: _direccionCtrl.text.trim(),
      telefono: _telefonoCtrl.text.trim(),
      paginaWeb: _paginaCtrl.text.trim(),
    );

    try {
      if (widget.universidad == null) {
        await _fs.crearUniversidad(u);
      } else {
        await _fs.actualizarUniversidad(u);
      }

      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (e) {
      // mostrar error
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Error'),
          content: Text(e.toString()),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.universidad != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Universidad' : 'Nueva Universidad'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _nitCtrl,
                  decoration: const InputDecoration(labelText: 'NIT'),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Campo requerido'
                      : null,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _nombreCtrl,
                  decoration: const InputDecoration(labelText: 'Nombre'),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Campo requerido'
                      : null,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _direccionCtrl,
                  decoration: const InputDecoration(labelText: 'Dirección'),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Campo requerido'
                      : null,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _telefonoCtrl,
                  decoration: const InputDecoration(labelText: 'Teléfono'),
                  keyboardType: TextInputType.phone,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Campo requerido'
                      : null,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _paginaCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Página web (http/https)',
                  ),
                  keyboardType: TextInputType.url,
                  validator: _validarUrl,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _isSaving ? null : _guardar,
                  child: Text(
                    _isSaving
                        ? 'Guardando...'
                        : (isEdit ? 'Actualizar' : 'Crear'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
