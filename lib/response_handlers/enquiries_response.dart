import 'package:workdone/models/dashboard_model.dart';
import 'package:workdone/models/enquiry_model.dart';

enum DashboardCard { OPEN, CLOSED, TODAY, UNASSIGNED }

DashboardCard getDashboardCard(String statusString) {
  switch (statusString) {
    case 'OPEN':
      return DashboardCard.OPEN;
    case 'CLOSED':
      return DashboardCard.CLOSED;
    case 'TODAY':
      return DashboardCard.TODAY;
    case 'UNASSIGNED':
      return DashboardCard.UNASSIGNED;
    default:
      throw Exception('Invalid status string: $statusString');
  }
}

class EnquiresResponse {
  bool? status;
  Map<DashboardCard, DashboardModel> dashboards = {};
  List<EnquiryModel>? enquires;
  String? error;

  EnquiresResponse.fromMap(Map<String, dynamic> data) {
    status = true;
    if (data['enquires'] != null) {
      enquires = EnquiryModel.listFromJson(data['enquires']);
    }
    if (data['dashboard'] != null) {
      (data['dashboard'] as Map).forEach((key, value) {
        dashboards[getDashboardCard(key as String)] =
            DashboardModel.fromJson(value);
      });
    }
  }

  EnquiresResponse.withError(this.status, this.error);
}
