class CreateAgentRes {
  final String email;
  final String id;

  CreateAgentRes({
    required this.email,
    required this.id,
  });

  // Factory constructor to create an instance from JSON
  factory CreateAgentRes.fromJson(Map<String, dynamic> json) {
    return CreateAgentRes(
      email: json['email'] as String,
      id: json['_id'] as String,
    );
  }

  // Method to convert an instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      '_id': id,
    };
  }
}
