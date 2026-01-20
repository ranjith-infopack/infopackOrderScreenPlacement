class DashboardModel {
  late String icon;
  late String label;

  DashboardModel({
    required this.icon,
    required this.label
  });

  DashboardModel.fromJson(Map<String, dynamic> json) {
    icon = json['icon'] as String;
    label = json['label'] as String;
  }

  static List<DashboardModel> listFromJson(List<dynamic> list) {
    List<DashboardModel> rows =
    list.map((i) => DashboardModel.fromJson(i)).toList();
    return rows;
  }
}