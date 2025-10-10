class Department {
  final dynamic id;
  final String name;
  final String? capital;
  final int? population;

  Department({
    required this.id,
    required this.name,
    this.capital,
    this.population,
  });

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'] ?? json['codigo_dane'] ?? json['code'],
      name: json['name'] ?? json['nombre'] ?? json['department'],
      capital: json['capital'] ?? json['stateCapital'],
      population: json['population'] is int
          ? json['population']
          : (json['population'] != null
                ? int.tryParse(json['population'].toString())
                : null),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'capital': capital,
    'population': population,
  };
}
