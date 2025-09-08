import 'dart:io';

class ComplaintRequest {
  final String complaintTitle;
  final String complaintDetails;
  final String bankAccountId;
  final List<dynamic> fileUrls;

  ComplaintRequest({
    required this.complaintTitle,
    required this.complaintDetails,
    required this.fileUrls,
    required this.bankAccountId,
  });

  factory ComplaintRequest.fromJson(Map<String, dynamic> json) {
    return ComplaintRequest(
      complaintTitle: json['title'],
      complaintDetails: json['details'],
      bankAccountId: json['bankAccountId'],
      fileUrls: List<dynamic>.from(json['fileUrls'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': complaintTitle,
      'details': complaintDetails,
      'fileUrls': fileUrls,
      'bankAccountId': bankAccountId,
    };
  }
}
