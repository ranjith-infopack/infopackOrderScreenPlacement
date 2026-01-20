import 'package:workdone/models/tag_model.dart';

import 'auth_user_model.dart';

class EnquiryModel {
  late String subject;
  late String content;
  late String inwardId;
  late String enquiryId;
  late String status;
  late String priority;
  List<TagModel>? tags;
  late AuthUserModel assignedUser;
  late DateTime createdAt;

  EnquiryModel({
    required this.subject,
    required this.content,
    required this.inwardId,
    required this.enquiryId,
    required this.status,
    required this.priority,
  });

  EnquiryModel.fromJson(Map<String, dynamic> json) {
    subject = json['subject'] as String;
    content = json['content'] as String;
    inwardId = json['inward_id'] as String;
    enquiryId = json['enquiry_id'] as String;
    status = json['status'] as String;
    priority = json['priority'] as String;
    createdAt = DateTime.parse(json['created_at'] as String);
    if (json['tags'] != null) {
      tags = TagModel.listFromJson(json['tags']);
    }

    if (json["assigned_user"] != null) {
      assignedUser = AuthUserModel.fromMap(json['assigned_user']);
    }
  }

  Map<String, dynamic> toJson() => {
        'inward_id': inwardId,
        'enquiry_id': enquiryId,
        'status': status,
        'priority': priority,
        'tags': tags?.map((tag) => tag.toJson()).toList(),
      };

  static List<EnquiryModel> listFromJson(List<dynamic> list) {
    List<EnquiryModel> rows =
        list.map((i) => EnquiryModel.fromJson(i)).toList();
    return rows;
  }
}
