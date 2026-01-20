// ignore_for_file: annotate_overrides, overridden_fields

import 'package:flutter/material.dart';
import 'my_text_style.dart';

class MyText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final int? fontWeight;
  final bool muted, xMuted;
  final double? letterSpacing;
  final Color? color;
  final TextDecoration decoration;
  final double? height;
  final double wordSpacing;
  final double? fontSize;
  final MyTextType textType;

  //Text Style
  final TextAlign? textAlign;
  final int? maxLines;
  final Locale? locale;
  final TextOverflow? overflow;
  final String? semanticsLabel;
  final bool? softWrap;
  final StrutStyle? strutStyle;
  final TextDirection? textDirection;
  final TextHeightBehavior? textHeightBehavior;
  final double? textScaleFactor;
  final TextWidthBasis? textWidthBasis;

  const MyText(this.text,
      {super.key,
      this.style,
      this.fontWeight = 500,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing = 0.15,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.bodyMedium,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.displayLarge(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.displayLarge,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.displayMedium(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.displayMedium,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.displaySmall(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.displaySmall,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.headlineLarge(this.text,
      {super.key,
      this.style,
      this.fontWeight = 500,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.headlineLarge,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.headlineMedium(this.text,
      {super.key,
      this.style,
      this.fontWeight = 500,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.headlineMedium,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.headlineSmall(this.text,
      {super.key,
      this.style,
      this.fontWeight = 500,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.headlineSmall,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.titleLarge(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.titleLarge,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.titleMedium(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.titleMedium,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.titleSmall(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.titleSmall,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.bodyLarge(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.bodyLarge,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.bodyMedium(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.bodyMedium,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.bodySmall(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.bodySmall,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.labelLarge(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.labelLarge,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.labelMedium(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.labelMedium,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  const MyText.labelSmall(this.text,
      {super.key,
      this.style,
      this.fontWeight,
      this.muted = false,
      this.xMuted = false,
      this.letterSpacing,
      this.color,
      this.decoration = TextDecoration.none,
      this.height,
      this.wordSpacing = 0,
      this.fontSize,
      this.textType = MyTextType.labelSmall,
      this.textAlign,
      this.maxLines,
      this.locale,
      this.overflow,
      this.semanticsLabel,
      this.softWrap,
      this.strutStyle,
      this.textDirection,
      this.textHeightBehavior,
      this.textScaleFactor,
      this.textWidthBasis});

  @override
  Widget build(BuildContext context) {
    TextStyle? textStyle;
    switch (textType) {
      case MyTextType.displayLarge:
        textStyle = MyTextStyle.displayLarge(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.displayMedium:
        textStyle = MyTextStyle.displayMedium(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.displaySmall:
        textStyle = MyTextStyle.displaySmall(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.headlineLarge:
        textStyle = MyTextStyle.headlineLarge(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.headlineMedium:
        textStyle = MyTextStyle.headlineMedium(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.headlineSmall:
        textStyle = MyTextStyle.headlineSmall(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.titleLarge:
        textStyle = MyTextStyle.titleLarge(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.titleMedium:
        textStyle = MyTextStyle.titleMedium(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.titleSmall:
        textStyle = MyTextStyle.titleSmall(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.bodyLarge:
        textStyle = MyTextStyle.bodyLarge(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.bodyMedium:
        textStyle = MyTextStyle.bodyMedium(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.bodySmall:
        textStyle = MyTextStyle.bodySmall(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.labelLarge:
        textStyle = MyTextStyle.labelLarge(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.labelMedium:
        textStyle = MyTextStyle.labelMedium(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
      case MyTextType.labelSmall:
        textStyle = MyTextStyle.labelSmall(
          fontWeight: fontWeight ?? 500,
          color: color,
          fontSize: fontSize,
          letterSpacing: letterSpacing,
          height: height,
          wordSpacing: wordSpacing,
          decoration: decoration,
          muted: muted,
          xMuted: xMuted,
        );
        break;
    }

    return Text(
      text,
      key: key,
      style: style ?? textStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      locale: locale,
      overflow: overflow,
      semanticsLabel: semanticsLabel,
      softWrap: softWrap,
      strutStyle: strutStyle,
      textDirection: textDirection,
      textHeightBehavior: textHeightBehavior,
      textScaleFactor: textScaleFactor,
      textWidthBasis: textWidthBasis,
    );
  }
}
