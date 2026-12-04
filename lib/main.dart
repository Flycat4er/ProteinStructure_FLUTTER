import 'package:flutter/material.dart';
import 'package:protein_structure/app.dart';
import 'package:protein_structure/common/settings/settings_storage.dart';

const String _locale = String.fromEnvironment('LOCALE');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await SettingsStorage.create();
  runApp(
    App(
      settings: settings,
      locale: _locale.isEmpty ? null : Locale(_locale),
    ),
  );
}