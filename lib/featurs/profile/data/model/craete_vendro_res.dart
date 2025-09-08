class CreateVendorRes {
  final String name;
  final String createdBy;
  final String relatedTo;
  final String id;
  final String createdAt;
  final int v;

  CreateVendorRes({
    required this.name,
    required this.createdBy,
    required this.relatedTo,
    required this.id,
    required this.createdAt,
    required this.v,
  });

  // Factory constructor to create an instance from JSON
  factory CreateVendorRes.fromJson(Map<String, dynamic> json) {
    return CreateVendorRes(
      name: json['name'],
      createdBy: json['createdBy'],
      relatedTo: json['relatedTo'],
      id: json['_id'],
      createdAt: json['createdAt'],
      v: json['__v'],
    );
  }

  // Method to convert an instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'createdBy': createdBy,
      'relatedTo': relatedTo,
      '_id': id,
      'createdAt': createdAt,
      '__v': v,
    };
  }
}
