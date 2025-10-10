import 'package:flutter/material.dart';
import '../services/api.dart';
import '../models/meal.dart';

class DetailPage extends StatefulWidget {
  final String id;
  final String name;
  final String thumbnail;

  const DetailPage({
    super.key,
    required this.id,
    required this.name,
    required this.thumbnail,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final ApiService _api = ApiService();
  Meal? _mealDetail;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchMealDetail();
  }

  Future<void> _fetchMealDetail() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final data = await _api.fetchMealDetail(widget.id);
      setState(() {
        _mealDetail = data;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.name)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Error: $_error'),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: _fetchMealDetail,
                        child: const Text('Reintentar'),
                      ),
                    ],
                  ),
                )
              : _mealDetail == null
                  ? const Center(child: Text('No se encontró la información.'))
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Image.network(
                              widget.thumbnail,
                              width: 250,
                              height: 250,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _mealDetail!.name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Categoría: ${_mealDetail!.category}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Área: ${_mealDetail!.area}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Instrucciones:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(_mealDetail!.instructions),
                        ],
                      ),
                    ),
    );
  }
}
