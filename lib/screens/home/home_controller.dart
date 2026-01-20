import 'package:workdone/models/dashboard_model.dart';
import 'package:workdone/models/enquiry_model.dart';
import 'package:workdone/response_handlers/enquiries_response.dart';

import '/controllers/connectivity_controller.dart';

class HomeController extends ConnectivityController {
  List<EnquiryModel>? enquires;
  Map<DashboardCard, DashboardModel>? dashboards;
  late bool isLoading = true;
  String? errorMessage;

  HomeController() {
    fetchSubscription();
  }

  void fetchSubscription() async {
    EnquiresResponse response = await apiProvider.getEnquiries();
    if (response.status == true) {
      enquires = response.enquires;
      dashboards = response.dashboards;
      isLoading = false;
    } else {
      errorMessage = response.error!;
    }

    notifyListeners();
  }

}
