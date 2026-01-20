import 'package:flutter/cupertino.dart';
import 'package:workdone/controllers/connectivity_controller.dart';
import 'package:workdone/response_handlers/generic_response.dart';

import '../../models/enquiry_model.dart';
import '../../models/tag_model.dart';

enum EnquiryStatus { OPEN, IN_PROGRESS, CLOSED }

enum EnquiryPriority { LOW, MEDIUM, HIGH }

class EnquiryDetailController extends ConnectivityController {
  late EnquiryModel enquiry;
  late bool saveChanges = false;

  final tagsController = TextEditingController();

  EnquiryDetailController(this.enquiry);

  void addTags(String text) {
    saveChanges = true;
    print("enquiry.tags :: ${enquiry.tags?.length ?? 0}");
    enquiry.tags ??= [];
    enquiry.tags?.add(TagModel(tagId: "", tag: text));
    tagsController.clear();
    print("enquiry.tags :: ${enquiry.tags?.length ?? 0}");
    notifyListeners();
  }

  void changeStatus(String value) {
    saveChanges = true;
    print("status value :: $value");
    enquiry.status = value;
    notifyListeners();
  }

  void changePriority(String value) {
    saveChanges = true;
    print("priority value :: $value");
    enquiry.priority = value;
    notifyListeners();
  }

  Future<dynamic> updateEnquire() async {
    GenericResponse response = await apiProvider.updateEnquiry(enquiry.toJson());
    if (response.status == true) {
      saveChanges = false;
      notifyListeners();
      return response.message;
    } else {
      return response.error;
    }
  }
}
