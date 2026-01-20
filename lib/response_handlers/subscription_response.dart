import 'package:workdone/models/agent_model.dart';
import 'package:workdone/models/subscription_model.dart';

class SubscriptionResponse {
  bool? status;
  List<SubscriptionModel>? subscriptions;
  List<AgentModel>? agents;
  String? error;

  SubscriptionResponse.fromMap(Map<String, dynamic> data) {
    status = true;
    if (data['agents'] != null) {
      agents = AgentModel.listFromJson(data['agents']);
    }
    if (data['subscriptions'] != null) {
      subscriptions = SubscriptionModel.listFromJson(data['subscriptions']);
    }

  }

  SubscriptionResponse.withError(this.status, this.error);
}
