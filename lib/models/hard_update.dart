class AppUpdateModel {
  static const String typeHard = 'hard';
  static const String typeSoft = 'soft';

  Map<String, dynamic> version;
  String type;

  AppUpdateModel(this.version, this.type);
}
