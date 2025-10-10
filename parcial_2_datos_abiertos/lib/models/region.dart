class Region {
  final int id;
  final String name;
  final String description;
  final List<String>? departments;

  Region({
    required this.id,
    required this.name,
    required this.description,
    this.departments,
  });

  factory Region.fromJson(Map<String, dynamic> json) {
    return Region(
      id: json['id'],
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      departments: json['departments'] != null
          ? List<String>.from(json['departments'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'departments': departments,
  };
}
