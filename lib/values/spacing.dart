import 'package:flutter/material.dart';

class PaddingSpacing {
  ///Mainly to inset small icon from small texts(value : 5)
  static EdgeInsets smallestPadding({
    bool? all,
    bool? top,
    bool? left,
    bool? right,
    bool? bottom,
  }) {
    if (all != null && all) {
      return const EdgeInsets.all(5);
    } else {
      return EdgeInsets.only(
        top: top == null
            ? 0
            : top
                ? 5
                : 0,
        left: left == null
            ? 0
            : left
                ? 5
                : 0,
        right: right == null
            ? 0
            : right
                ? 5
                : 0,
        bottom: bottom == null
            ? 0
            : bottom
                ? 5
                : 0,
      );
    }
  }

  ///Mainly to inset a whole screen view (value : 15)
  static EdgeInsets mediumPadding({
    bool? all,
    bool? top,
    bool? left,
    bool? right,
    bool? bottom,
  }) {
    if (all != null && all) {
      return const EdgeInsets.all(15);
    } else {
      return EdgeInsets.only(
        top: top == null
            ? 0
            : top
                ? 15
                : 0,
        left: left == null
            ? 0
            : left
                ? 15
                : 0,
        right: right == null
            ? 0
            : right
                ? 15
                : 0,
        bottom: bottom == null
            ? 0
            : bottom
                ? 15
                : 0,
      );
    }
  }

  //25
  static EdgeInsets largestPadding({
    bool? all,
    bool? top,
    bool? left,
    bool? right,
    bool? bottom,
  }) {
    if (all != null && all) {
      return const EdgeInsets.all(25);
    } else {
      return EdgeInsets.only(
        top: top == null
            ? 0
            : top
                ? 25
                : 0,
        left: left == null
            ? 0
            : left
                ? 25
                : 0,
        right: right == null
            ? 0
            : right
                ? 25
                : 0,
        bottom: bottom == null
            ? 0
            : bottom
                ? 25
                : 0,
      );
    }
  }

  static dropDownPadding() {
    return const EdgeInsets.symmetric(horizontal: 20, vertical: 5);
  }

  static bottomNavBarPadding() {
    return const EdgeInsets.all(8);
  }


  static exitButtonInnerPadding() {
    return const EdgeInsets.all(9);
  }
}

class SizedBoxSpacing {}
