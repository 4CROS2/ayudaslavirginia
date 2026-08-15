import 'package:ayudas_la_virginia/src/core/localization/app_localizations.dart';
import 'package:flutter/material.dart';

extension AppLocalization on BuildContext {
  AppLocalizations get localization => AppLocalizations.of(this)!;
}
