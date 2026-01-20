class TagModel {
  late String tagId;
  late String tag;

  TagModel({required this.tagId, required this.tag});

  TagModel.fromJson(Map<String, dynamic> json) {
    tagId = json['tag_id'] as String;
    tag = json['tag'] as String;
  }

  static List<TagModel> listFromJson(List<dynamic> list) {
    List<TagModel> rows = list.map((i) => TagModel.fromJson(i)).toList();
    return rows;
  }

  Map<String, dynamic> toJson() => {
    'tag': tag,
    'tag_id': tagId
  };
}
