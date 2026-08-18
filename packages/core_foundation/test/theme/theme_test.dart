import 'package:core_foundation/core_foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Application themes', () {
    test('expose initialized light and dark ThemeData instances', () {
      expect(LightTheme.instance, isA<ThemeBase>());
      expect(LightTheme.instance.data.brightness, Brightness.light);
      expect(DarkTheme.instance.data.brightness, Brightness.dark);
    });
  });
}
