import 'dart:math' as math;

import 'package:flutter/widgets.dart';

class AppResponsive {
  AppResponsive(this.context);

  static const double _designWidth = 390;
  static const double _designHeight = 844;

  final BuildContext context;

  Size get _size => MediaQuery.sizeOf(context);

  double get _widthScale => _size.width / _designWidth;
  double get _heightScale => _size.height / _designHeight;

  double _safeScale(double raw) => raw.clamp(0.85, 1.25).toDouble();

  double w(double value) => value * _safeScale(_widthScale);
  double h(double value) => value * _safeScale(_heightScale);
  double r(double value) => value * _safeScale(math.min(_widthScale, _heightScale));
  double sp(double value) => value * _safeScale((_widthScale + _heightScale) / 2);
}
