import 'package:flutter/rendering.dart';

class Gradients {
  static const Gradient primaryGradient = LinearGradient(
    begin: Alignment(0.63249, 0.51526),
    end: Alignment(0.02309, 0.61186),
    stops: [
      0,
      1,
    ],
    colors: [
      Color.fromARGB(255, 167, 91, 255),
      Color.fromARGB(255, 102, 0, 218),
    ],
  );
  static const Gradient secondaryGradient = LinearGradient(
    begin: Alignment(0.34567, 0.44167),
    end: Alignment(1.11569, 0.64337),
    stops: [
      0,
      1,
    ],
    colors: [
      Color.fromARGB(255, 255, 130, 168),
      Color.fromARGB(255, 251, 53, 113),
    ],
  );
  static const Gradient ternaryGradient = LinearGradient(
    begin: Alignment(0.10249, 0.40471),
    end: Alignment(1.02041, 0.68224),
    stops: [
      0,
      1,
    ],
    colors: [
      Color.fromARGB(255, 172, 196, 255),
      Color.fromARGB(255, 95, 124, 206),
    ],
  );
  static const Gradient shadowGradient = LinearGradient(
    begin: Alignment.bottomRight,
    end: Alignment.topLeft,
    stops: [0.1, 0.4, 0.6],
    colors: [Color(0x0d000000), Color(0x1a000000), Color(0x0d000000)],
  );
  static const Gradient createGradient = LinearGradient(
    begin: Alignment(0.10249, 0.40471),
    end: Alignment(1.02041, 0.68224),
    stops: [
      0,
      1,
    ],
    colors: [
      Color(0xffFF8331),
      Color(0xffFFD460),
    ],
  );

  static const Gradient pitchGradient = LinearGradient(
    begin: Alignment.bottomRight,
    end: Alignment.topLeft,
    stops: [
      0,
      1,
    ],
    colors: [
      Color(0xffFF8331),
      Color(0xffFFD460),
    ],
  );

  static const Gradient featuredGradient = LinearGradient(
    begin: Alignment.bottomRight,
    end: Alignment.topLeft,
    stops: [
      0,
      1,
    ],
    colors: [
      Color(0xff5A63D8),
      Color(0xffCD90E1),
    ],
  );

  static const Gradient backgroundGradient = LinearGradient(
    begin: Alignment(0.52664, 0.04916),
    end: Alignment(0.9687, 1.22973),
    stops: [
      0,
      1,
    ],
    colors: [
      Color.fromARGB(255, 237, 17, 100),
      Color.fromARGB(253, 62, 0, 132),
    ],
  );
}
