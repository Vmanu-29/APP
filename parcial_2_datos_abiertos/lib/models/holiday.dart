class Holiday {
  final int id;
  final String name;
  final String description;
  final String date; // formato YYYY-MM-DD
  final bool fixed; // si se repite cada año
  final bool global; // si aplica para todo el país
  final String type; // tipo de feriado: nacional, regional, religioso

  Holiday({
    required this.id,
    required this.name,
    required this.description,
    required this.date,
    required this.fixed,
    required this.global,
    required this.type,
  });

  factory Holiday.fromJson(Map<String, dynamic> json) {
    return Holiday(
      id: json['id'],
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      date: json['date'] ?? '',
      fixed: json['fixed'] ?? false,
      global: json['global'] ?? false,
      type: json['type'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'date': date,
    'fixed': fixed,
    'global': global,
    'type': type,
  };
}
