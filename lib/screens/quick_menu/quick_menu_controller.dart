import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:workdone/controllers/connectivity_controller.dart';
import 'package:workdone/response_handlers/generic_response.dart';
import 'package:workdone/response_handlers/subscription_response.dart';

import '../../models/agent_model.dart';
import '../../models/subscription_model.dart';

class QuickMenuController extends ConnectivityController {
  List<SubscriptionModel>? subscriptions;
  List<AgentModel>? agents;
  late bool isLoading = true;
  String? errorMessage;

  QuickMenuController() {
    fetchSubscription();
  }

  void fetchSubscription() async {
    SubscriptionResponse response = await apiProvider.subscriptions();
    if (response.status == true) {
      subscriptions = response.subscriptions;
      agents = response.agents;
      isLoading = false;
    } else {
      errorMessage = response.error!;
    }

    notifyListeners();
  }

  Future<dynamic> syncAgent(AgentModel agent) async {
    GenericResponse response = await apiProvider.fetchMessage(agent.agentId);
    if (response.status == true) {
      isLoading = false;
      notifyListeners();
      return response.message;
    } else {
      errorMessage = response.error!;
    }
  }

  Future<dynamic> agentCrentials(
      Map<String, String> data, String subscriptionId) async {
    if (isLoading) return;
    isLoading = true;
    notifyListeners();
    final tokenUrl = Uri.https('oauth2.googleapis.com', '/token');
    final response_ = await http.post(tokenUrl,
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: data);

    final tokenData = jsonDecode(response_.body);
    Map<String, dynamic> token = {
      'access_token': tokenData['access_token'],
      'refresh_token': tokenData['refresh_token'],
      'expire_date': tokenData['expires_in'],
      'raw_data': response_.body,
    };

    GenericResponse response = await apiProvider.updateAgentCredentials(token);
    if (response.status == true) {
      isLoading = false;
      notifyListeners();
    }
  }
}
