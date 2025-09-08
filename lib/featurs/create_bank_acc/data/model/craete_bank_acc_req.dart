
import 'package:gamingpe/featurs/accounts/data/models/find_by_vendor_model.dart';

class KeyValue {
  final String key;
  final String value;

  KeyValue({required this.key, required this.value});

  // Factory constructor to create an instance from a JSON map
  factory KeyValue.fromJson(Map<String, dynamic> json) {
    return KeyValue(
      key: json['key'],
      value: json['value'],
    );
  }

  // Method to convert an instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'value': value,
    };
  }
}
class CreateBankAccountReq {
  final String? bankId;
  final String? name;
  final String? upiId;
  final String? number;
  final String? vendorId;
  final String? userId;
  final String? dailyLimit;
  final String? qrcodeUrl;
  final String? ifscCode;
  final bool? otpAccess;
  final String? trxnPassword;
  final String? password;
  final String? username;
  final String? loginId;
  final String? registeredPhoneNo;
  final String? agentId;
  final List<KeyValue>? keyValueList;
  final List<Qr>? qrList;

  CreateBankAccountReq({
    this.bankId,
    this.name,
    this.upiId,
    this.number,
    this.vendorId,
    this.userId,
    this.dailyLimit,
    this.qrcodeUrl,
    this.ifscCode,
    this.otpAccess,
    this.trxnPassword,
    this.password,
    this.username,
    this.loginId,
    this.registeredPhoneNo,
    this.agentId,
    this.keyValueList,
    this.qrList,
  });

  factory CreateBankAccountReq.fromJson(Map<String, dynamic> json) {
    return CreateBankAccountReq(
      bankId: json['bankId'],
      name: json['name'],
      upiId: json['upi_id'],
      number: json['number'],
      vendorId: json['vendorId'],
      userId: json['userId'],
      dailyLimit: json['dailyLimit'],
      qrcodeUrl: json['qrcodeUrl'],
      ifscCode: json['ifscCode'],
      otpAccess: json['otpAccess'],
      trxnPassword: json['trxnPassword'],
      password: json['password'],
      username: json['username'],
      loginId: json['loginId'],
      registeredPhoneNo: json['registeredPhoneNo'],//hww
      agentId: json['agentId'],
      keyValueList: (json['keyValueList'] as List<dynamic>?)
          ?.map((e) => KeyValue.fromJson(e))
          .toList(),
      qrList: (json['qrsList'] as List<dynamic>?)
          ?.map((e) => Qr.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bankId': bankId,
      'name': name,
      'upi_id': upiId,
      'number': number,
      'vendorId': vendorId,
      'userId': userId,
      'dailyLimit': dailyLimit,
      'qrcodeUrl': qrcodeUrl,
      'ifscCode': ifscCode,
      'otpAccess': otpAccess,
      'trxnPassword': trxnPassword,
      'password': password,
      'username': username,
      'loginId': loginId,
      'registeredPhoneNo': registeredPhoneNo,
      'agentId': agentId,
      'keyValueList': keyValueList?.map((e) => e.toJson()).toList(),
      'qrsList': qrList?.map((e) => e.toJson()).toList(),
    };
  }
}

// class CreateBankAccountReq {
//   final String? bankId; // Required
//   final String? name; // Required
//   final String? upiId; // Optional
//   final String? number; // Required
//   final String? vendorId; // Optional
//   final String? userId; // Optional
//   final String? dailyLimit; // Optional
//   final String? qrcodeUrl; // Optional
//   final String? ifscCode; // Optional
//   final bool? otpAccess; // Optional
//   final String? trxnPassword; // Optional
//   final String? password; // Optional
//   final String? username; // Optional
//   final String? loginId; // Optional
//   final String? registeredPhoneNo; // Optional
//   final String? agentId; // Optional
//   final List<KeyValue>? keyValueList; // Optional
//   final List<Qr>? qrList ; // ✅ Not List<Qr>
//   // final List<Map<String, dynamic>>? qrsList; // ✅ Not List<Qr>
//
//   // final List<Qr>? qrsList; // Optional
//
//   CreateBankAccountReq({
//       this.bankId,
//       this.name,
//     this.upiId,
//     this.registeredPhoneNo,
//       this.number,
//     this.vendorId,
//     this.userId,
//     this.dailyLimit,
//     this.qrcodeUrl,
//     this.ifscCode,
//     this.otpAccess,
//     this.trxnPassword,
//     this.qrsList,
//     this.password,
//     this.username,
//     this.loginId,
//     this.agentId,
//     this.keyValueList,
//   });
//
//   // Factory constructor to create an instance from a JSON map
//   factory CreateBankAccountReq.fromJson(Map<String, dynamic> json) {
//     return CreateBankAccountReq(
//       bankId: json['bankId'],
//       name: json['name'],
//       upiId: json['upi_id'],
//       registeredPhoneNo: json['registeredPhoneNo'],
//       number: json['number'],
//       vendorId: json['vendorId'],
//       userId: json['userId'],
//       // dailyLimit: json['daily_limit'],
//       dailyLimit: json['dailyLimit'],
//       qrcodeUrl: json['qrcodeUrl'],
//       ifscCode: json['ifscCode'],
//       otpAccess: json['otpAccess'],
//       trxnPassword: json['trxnPassword'],
//       password: json['password'],
//       username: json['username'],
//       loginId: json['loginId'],
//       agentId: json['agentId'],
//       qrsList: (json['qrsList'] as List<dynamic>?)
//           ?.map((e) => e as Map<String, dynamic>)
//           .toList() ?? [],
//       // qrsList: (json['qrsList'] as List<Qr>?)
//       //     ?.where((element) => element is String)
//       //     .toList() ?? [],
//
//       // qrsList: (json['qrsList'] as List<Qr>?)
//       //     ?.where((element) => element is String) // Example: Ensuring all elements are strings
//       //     .toList() ?? [],
//     // );
//       keyValueList: json['keyValueList'] != null
//           ? (json['keyValueList'] as List)
//           .map((item) => KeyValue.fromJson(item))
//           .toList()
//           : null,
//     );
//   }
//
//   // Method to convert an instance to JSON
//   Map<String, dynamic> toJson() {
//     return {
//       'bankId': bankId,
//       'name': name,
//       'upi_id': upiId,
//       'number': number,
//       'vendorId': vendorId,
//       'userId': userId,
//       // 'daily_limit': dailyLimit,
//       'dailyLimit': dailyLimit,
//       'qrcodeUrl': qrcodeUrl,
//       'ifscCode': ifscCode,
//       'otpAccess': otpAccess,
//       'qrsList': qrsList ?? [],
//       'trxnPassword': trxnPassword,
//       'password': password,
//       'username': username,
//       'registeredPhoneNo': registeredPhoneNo,
//       'loginId': loginId,
//       'agentId': agentId,
//       'keyValueList': keyValueList?.map((item) => item.toJson()).toList(),
//     };
//   }
// }
