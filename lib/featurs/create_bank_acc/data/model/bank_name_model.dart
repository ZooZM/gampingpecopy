





class BankNameModel {
  final String id;
  final String name;
  final int version;
  final List <UploadExcelFileHeaderInfo>? uploadExcelFileHeaderInfo;
  final UploadCSVFileHeaderInfo? uploadCSVFileHeaderInfo;

  BankNameModel({
    required this.id,
    required this.name,
    required this.version,
    this.uploadExcelFileHeaderInfo,
    this.uploadCSVFileHeaderInfo,
  });

  factory BankNameModel.fromJson(Map<String, dynamic> json) {
    return BankNameModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      version: json['__v'] ?? 0,
      uploadExcelFileHeaderInfo: json["uploadExcelFileHeaderInfo"] != null
          ? List<UploadExcelFileHeaderInfo>.from(
          (json["uploadExcelFileHeaderInfo"] as List)
              .map((e) => UploadExcelFileHeaderInfo.fromJson(e)))
          : null,
      uploadCSVFileHeaderInfo: json['uploadCSVFileHeaderInfo'] != null
          ? UploadCSVFileHeaderInfo.fromJson(json['uploadCSVFileHeaderInfo'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      '__v': version,
      "uploadExcelFileHeaderInfo": uploadExcelFileHeaderInfo?.map((e) => e.toJson()).toList(),      'uploadCSVFileHeaderInfo': uploadCSVFileHeaderInfo?.toJson(),
    };
  }
}

class UploadExcelFileHeaderInfo {
  final int header;
  final List<int>? bankAccountIndex;
  final Balances? balances;
  final DataIndex? dataIndex;

  UploadExcelFileHeaderInfo({
    required this.header,
    this.bankAccountIndex,
    this.balances,
    this.dataIndex,
  });

  factory UploadExcelFileHeaderInfo.fromJson(Map<String, dynamic> json) {
    return UploadExcelFileHeaderInfo(
      header: json['header'] ?? 0,
      bankAccountIndex: json['bankAccountIndex'] != null
          ? List<int>.from(json['bankAccountIndex'])
          : null,
      balances: json['balances'] != null
          ? Balances.fromJson(json['balances'])
          : null,
      dataIndex: json['dataIndex'] != null
          ? DataIndex.fromJson(json['dataIndex'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'header': header,
      'bankAccountIndex': bankAccountIndex,
      'balances': balances?.toJson(),
      'dataIndex': dataIndex?.toJson(),
    };
  }
}

class UploadCSVFileHeaderInfo {
  final int header;
  final List<int>? bankAccountIndex;
  final DataIndex? dataIndex;

  UploadCSVFileHeaderInfo({
    required this.header,
    this.bankAccountIndex,
    this.dataIndex,
  });

  factory UploadCSVFileHeaderInfo.fromJson(Map<String, dynamic> json) {
    return UploadCSVFileHeaderInfo(
      header: json['header'] ?? 0,
      bankAccountIndex: json['bankAccountIndex'] != null
          ? List<int>.from(json['bankAccountIndex'])
          : null,
      dataIndex: json['dataIndex'] != null
          ? DataIndex.fromJson(json['dataIndex'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'header': header,
      'bankAccountIndex': bankAccountIndex,
      'dataIndex': dataIndex?.toJson(),
    };
  }
}

class Balances {
  final List<int>? totalCredit;

  Balances({this.totalCredit});

  factory Balances.fromJson(Map<String, dynamic> json) {
    return Balances(
      totalCredit: json['totalCredit'] != null
          ? List<int>.from(json['totalCredit'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalCredit': totalCredit,
    };
  }
}

class DataIndex {
  final int date;
  final int data;
  final int amount;

  DataIndex({
    required this.date,
    required this.data,
    required this.amount,
  });

  factory DataIndex.fromJson(Map<String, dynamic> json) {
    return DataIndex(
      date: json['date'] ?? 0,
      data: json['data'] ?? 0,
      amount: json['amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'data': data,
      'amount': amount,
    };
  }
}
