class SafariModel {
  final String path;
  final String name;
  final String description;
  final String location;

  SafariModel({
    required this.path,
    required this.name,
    required this.description,
    required this.location,
  });

  Map<String, dynamic> toJson() {
    return {
      'path': path,
      'name': name,
      'description': description,
      'location': location,
    };
  }

  factory SafariModel.fromJson(Map<String, dynamic> json) {
    return SafariModel(
      path: json['path'],
      name: json['name'],
      description: json['description'],
      location: json['location'],
    );
  }
}
