class AddVersionResponse {
  final String link;
  final String version;

  AddVersionResponse({required this.link, required this.version});

  // Factory constructor to create an instance from JSON
  factory AddVersionResponse.fromJson(Map<String, dynamic> json) {
    return AddVersionResponse(
      link: json['link'] as String,
      version: json['version'] as String,
    );
  }

  // Method to convert an instance to JSON
  Map<String, dynamic> toJson() {
    return {'link': link, 'version': version};
  }
}
