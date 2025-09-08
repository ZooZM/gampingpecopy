
import 'package:easy_localization/easy_localization.dart';
 import '../../../../bases/pagination/model/pagination_api_model.dart';

class ComplaintModel  {
// class ComplaintModel extends BaseResModel<List<Complaint>> {
  final List<Complaint>? _data;
  final int? status;
  final String? message;
  final PaginationApiModel? meta;


  ComplaintModel(
      this._data, {
        this.status,
        this.message,
        this.meta,
      });

  @override
  List<Complaint>? get data => _data;

  factory ComplaintModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic>? items = json['data'];
    final List<Complaint>? complaints =
    items?.map((e) => Complaint.fromJson(e)).toList();

    final PaginationApiModel paginationMeta = PaginationApiModel.fromJson({
      'total': json['total'],
      'pages': json['pages'],
      'currentPage': json['currentPage'],
    });

    return ComplaintModel(
      complaints,
      message: json['message'] as String?,
      status: json['code'] as int?,
      meta: paginationMeta

    );

  }
  String printAllData() {
    final buffer = StringBuffer()
      ..writeln('Status: $status')
      ..writeln('Message: $message');
    if (meta != null) {
      buffer.writeln('Total: ${meta!.total}, Pages: ${meta!.pages}, Current Page: ${meta!.currentPage}');
    }
    if (_data != null && _data!.isNotEmpty) {
      buffer.writeln('Complaints:');
      for (var complaint in _data!) {
        buffer.writeln(complaint); // assumes Complaint.toString() is meaningful
      }
    } else {
      buffer.writeln('No complaints available.');
    }
    return buffer.toString();
  }

  @override
  int get statusNumber => throw UnimplementedError();
}

class Complaint {
  final String id;
  final String title;
  final String details;
  final List<String> fileUrls;
  final DateTime createdAt;
  final int v;
  final CreatedBy? createdBy;

  Complaint({
    required this.id,
    required this.title,
    required this.details,
    required this.fileUrls,
    required this.createdAt,
    required this.v,
    this.createdBy,
  });

  get createdAtFixedDay => DateFormat('yyyy-MM-dd').format(createdAt);
  get createdAtFixedHour => DateFormat('HH:mm:ss').format(createdAt);

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      id: json['_id'],
      title: json['title'],
      details: json['details'],
      fileUrls: List<String>.from(json['fileUrls']),
      createdAt: DateTime.parse(json['createdAt']),
      v: json['__v'],
      createdBy: json['createdBy'] != null
          ? CreatedBy.fromJson(json['createdBy'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'details': details,
      'fileUrls': fileUrls,
      'createdAt': createdAt.toIso8601String(),
      '__v': v,
      'createdBy': createdBy?.toJson(),
    };
  }
}

class CreatedBy {
  final String id;
  final String username;

  CreatedBy({
    required this.id,
    required this.username,
  });

  factory CreatedBy.fromJson(Map<String, dynamic> json) {
    return CreatedBy(
      id: json['_id'],
      username: json['username'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'username': username,
    };
  }
}
