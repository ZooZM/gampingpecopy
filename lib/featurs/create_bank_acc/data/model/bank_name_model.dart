import 'package:gamingpe/featurs/create_bank_acc/data/model/upload_csv_file_header_info.dart';
import 'package:gamingpe/featurs/create_bank_acc/data/model/upload_excel_file_header_info.dart';

class BankNameModel {
  final String id;
  final String name;
  final int version;
  final List<UploadExcelFileHeaderInfo>? uploadExcelFileHeaderInfo;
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
              (json["uploadExcelFileHeaderInfo"] as List).map(
                (e) => UploadExcelFileHeaderInfo.fromJson(e),
              ),
            )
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
      "uploadExcelFileHeaderInfo": uploadExcelFileHeaderInfo
          ?.map((e) => e.toJson())
          .toList(),
      'uploadCSVFileHeaderInfo': uploadCSVFileHeaderInfo?.toJson(),
    };
  }
}

class DataIndex {
  final int date;
  final int data;
  final int amount;

  DataIndex({required this.date, required this.data, required this.amount});

  factory DataIndex.fromJson(Map<String, dynamic> json) {
    return DataIndex(
      date: json['date'] ?? 0,
      data: json['data'] ?? 0,
      amount: json['amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'date': date, 'data': data, 'amount': amount};
  }
}
