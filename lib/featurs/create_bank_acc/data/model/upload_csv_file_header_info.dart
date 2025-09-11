import 'package:gamingpe/featurs/accounts/data/models/find_by_vendor_model.dart';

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
