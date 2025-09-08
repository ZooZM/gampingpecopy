
class ComplaintBankAccount {
  final String id;
  final String name;
  final String number;
  final int status;
  final ComplaintBank bank;

  ComplaintBankAccount({
    required this.id,
    required this.name,
    required this.number,
    required this.status,
    required this.bank,
  });

  factory ComplaintBankAccount.fromJson(Map<String, dynamic> json) {
    return ComplaintBankAccount(
      id: json['_id'],
      name: json['name'],
      number: json['number'],
      status: json['status'],
      bank: ComplaintBank.fromJson(json['bankId']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'number': number,
      'status': status,
      'bankId': bank.toJson(),
    };
  }

  static List<ComplaintBankAccount> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => ComplaintBankAccount.fromJson(json)).toList();
  }
}

class ComplaintBank {
  final String id;
  final String name;

  ComplaintBank({required this.id, required this.name});

  factory ComplaintBank.fromJson(Map<String, dynamic> json) {
    return ComplaintBank(
      id: json['_id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
    };
  }
}
