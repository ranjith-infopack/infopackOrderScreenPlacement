import 'dart:collection';
import 'dart:developer';

class BaseResponse<T> {
  late int status;
  T? data;
  String? error;
  Pages? pages;

  BaseResponse({required this.status, this.data, this.error, this.pages});

  BaseResponse.fromJson(Map<String, dynamic> json, this.data) {
    // must be part of the response
    status = json['status'];

    // optional
    if (json['error'] != null) {
      error = json['error'];
    }

    // print(json['data'].runtimeType);
    // print(json['data'] is LinkedHashMap);

    try {
      if (json['data'] != null && json['data'] is LinkedHashMap && json['data']['pages'] != null) {
        pages = Pages.fromJson(json['data']['pages']);
      }
    } on Exception catch (e) {
      log(e.toString());
    }
  }
}

class Pages {
  late int totalCount;
  late int totalPages;
  late int pageSize;
  late int currentPage;
  late bool next;

  Pages({
    required this.totalCount,
    required this.totalPages,
    required this.pageSize,
    required this.currentPage,
    required this.next,
  });

  Pages.fromJson(Map<String, dynamic> json) {
    totalCount = json['totalCount'];
    totalPages = json['totalPages'];
    pageSize = json['pageSize'];
    currentPage = json['currentPage'];
    next = json['next'];
  }
}
