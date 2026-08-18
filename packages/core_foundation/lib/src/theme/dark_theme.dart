import 'package:flutter/material.dart';
import 'package:core_foundation/src/theme/theme_base.dart';

final class DarkTheme extends ThemeBase {
  DarkTheme._() : super(ThemeData.dark());

  static final DarkTheme instance = DarkTheme._();
}
