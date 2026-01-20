import 'package:flutter/material.dart';

extension HexColor on Color {
  /// String is in the format "aabbcc" or "ffaabbcc" with an optional leading "#".
  static Color fromHex(String? hexString) {
    if (hexString == null) {
      return Colors.white;
    }
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  static List<Color> fromHexList(List<String>? hexStringList) {
    if (hexStringList == null || hexStringList.isEmpty) {
      return [Colors.white];
    }
    List<Color> colorList = [];
    for (var element in hexStringList) {
      colorList.add(fromHex(element));
    }
    return colorList;
  }
}
