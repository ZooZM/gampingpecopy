// class PaginationApiModel {
//   int? page, totalPages, totalResults;
//   bool? hasNext, hasPrevious;
//   PaginationApiModel({
//     this.totalResults,
//     this.hasPrevious = true,
//     this.page = 1,
//     this.hasNext = true,
//     this.totalPages,
//   });
//
//   factory PaginationApiModel.fromJson(Map<String, dynamic> map) {
//
//     return PaginationApiModel(
//       totalResults: map['total'],
//       hasPrevious:  (1 < map["page"]),
//       page: map["page"],
//       hasNext: (map["page"] < map['last_page'])&& map["page"]!= map['last_page'],
//       totalPages: map['last_page'],
//     );
//   }
// }


class PaginationApiModel {
  int? currentPage, pages, total;
  bool? hasNext, hasPrevious;

  PaginationApiModel({
    this.total,
    this.currentPage = 1,
    this.pages ,
    this.hasNext = true,
    this.hasPrevious = false,
  });

  // factory PaginationApiModel.fromJson(Map<String, dynamic> json) {
  //   final int currentPage = json['currentPage'] ?? 1;
  //   final int totalPages = json['pages'] ?? 1;
  //   final bool hasNext = currentPage < totalPages;
  //
  //   print("DEBUG Pagination: totalPages = $totalPages, currentPage = $currentPage, hasNext = $hasNext");
  //
  //   return PaginationApiModel(
  //     total: json['total'],
  //     pages: totalPages,
  //     currentPage: currentPage,
  //     hasNext: hasNext,
  //     hasPrevious: currentPage > 1,
  //   );
  // }
  factory PaginationApiModel.fromJson(Map<String, dynamic> json) {
    final int? totalPages = json['pages']; // Now correctly assigned

    print("DEBUG Pagination: totalPages = $totalPages, currentPage = ${json['currentPage']}");

    return PaginationApiModel(
      total: json['total'],
      pages: totalPages, // Now nullable if missing
      currentPage: json['currentPage'] ?? 1,
      hasNext: (json['currentPage'] ?? 1) < (totalPages ?? 1), // Safe comparison
      hasPrevious: (json['currentPage'] ?? 1) > 1,
    );
  }

}
