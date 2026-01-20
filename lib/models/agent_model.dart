class AgentModel {
  late String agentId;
  late String name;
  late String email;
  late String imageUrl;
  late DateTime lastSyncDate;
  late int status;

  AgentModel({
    required this.agentId,
    required this.name,
    required this.email,
    required this.imageUrl,
    required this.lastSyncDate,
    required this.status,
  });

  AgentModel.fromJson(Map<String, dynamic> json) {
    agentId = json['agent_id'] as String;
    name = json['name'] as String;
    email = json['email'] as String;
    imageUrl = json['image_url'] as String;
    lastSyncDate = DateTime.parse(json['last_sync_date'] as String);
    status = json['status'] as int;
  }

  static List<AgentModel> listFromJson(List<dynamic> list) {
    List<AgentModel> rows =
    list.map((i) => AgentModel.fromJson(i)).toList();
    return rows;
  }
}