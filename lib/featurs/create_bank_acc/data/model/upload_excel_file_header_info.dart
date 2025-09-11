import 'package:gamingpe/featurs/create_bank_acc/data/model/balances.dart';
import 'package:gamingpe/featurs/create_bank_acc/data/model/bank_name_model.dart';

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
