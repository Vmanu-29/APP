class Airport {
  final int id;
  final String name;
  final String code;
  final String city;
  final String department;
  final double? latitude;
  final double? longitude;

  Airport({
    required this.id,
    required this.name,
    required this.code,
    required this.city,
    required this.department,
    this.latitude,
    this.longitude,
  });

  factory Airport.fromJson(Map<String, dynamic> json) {
    return Airport(
      id: json['id'],
      name: json['name'] ?? '',
      code: json['code'] ?? '',
      city: json['city'] ?? '',
      department: json['department'] ?? '',
      latitude: json['latitude'] != null
          ? double.tryParse(json['latitude'].toString())
          : null,
      longitude: json['longitude'] != null
          ? double.tryParse(json['longitude'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'code': code,
    'city': city,
    'department': department,
    'latitude': latitude,
    'longitude': longitude,
  };
}
