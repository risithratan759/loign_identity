import 'package:flutter/widgets.dart';

class Responsive {
  static double wp(BuildContext c, double percent) =>
      MediaQuery.of(c).size.width * percent / 100;
  static double hp(BuildContext c, double percent) =>
      MediaQuery.of(c).size.height * percent / 100;
}
