import 'package:flutter/material.dart';
import 'package:core_foundation/src/theme/theme_base.dart';

final class LightTheme extends ThemeBase {
  LightTheme._() : super(ThemeData.light());

  static final LightTheme instance = LightTheme._();
}
