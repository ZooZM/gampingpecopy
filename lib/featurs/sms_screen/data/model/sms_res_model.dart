class SmsResponseModel {
  final String? receivedDate;
  final String messageId;
  final String messageContent;
  final String phoneNumber;
  final String registeredPhoneNo;

  SmsResponseModel({
    required this.messageId,
    required this.messageContent,
    required this.phoneNumber,
    this.registeredPhoneNo = "",
    this.receivedDate,
  });

  // Factory constructor for creating an instance from a JSON object
  factory SmsResponseModel.fromJson(Map<String, dynamic> json) {
    return SmsResponseModel(
      messageId: json['messageId'] as String,
      messageContent: json['messageContent'] as String,
      phoneNumber: json['phoneNumber'] as String,
      registeredPhoneNo: json['registeredPhoneNo'] as String? ?? "",
      receivedDate: json['receivedDate'] as String?,
    );
  }

  // Method to convert an instance to JSON format
  Map<String, dynamic> toJson() {
    return {
      'messageId': messageId,
      'messageContent': messageContent,
      'phoneNumber': phoneNumber,
      'registeredPhoneNo': registeredPhoneNo,
      'receivedDate': receivedDate,
    };
  }

  // Static method to parse a list of JSON objects into a list of models
  static List<SmsResponseModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => SmsResponseModel.fromJson(json)).toList();
  }
}
