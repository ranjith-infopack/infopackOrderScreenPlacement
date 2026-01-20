class SubscriptionModel {
  late String subscriptionId;
  late String name;
  late String description;
  late String logoUrl;
  late String captureUrl;
  late String callbackUrl;
  late Map<String, dynamic> credentials;

  SubscriptionModel({
    required this.subscriptionId,
    required this.name,
    required this.description,
    required this.logoUrl,
    required this.captureUrl,
    required this.callbackUrl,
    required this.credentials,
  });

  SubscriptionModel.fromJson(Map<String, dynamic> json) {
    subscriptionId = json['subscription_id'] as String;
    name = json['name'] as String;
    description = json['description'] as String;
    logoUrl = json['logo_url'] as String;
    captureUrl = json['capture_url'] as String;
    callbackUrl = json['callback_url'] as String;
    credentials = json['credentials'] as Map<String, dynamic>;
  }

  static List<SubscriptionModel> listFromJson(List<dynamic> list) {
    List<SubscriptionModel> rows =
        list.map((i) => SubscriptionModel.fromJson(i)).toList();
    return rows;
  }
}
