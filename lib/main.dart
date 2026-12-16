import 'package:flutter/material.dart';

import 'app.dart';
import 'data/language_controller.dart';
import 'data/shared_preferences_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final languageController = LanguageController(
    storage: SharedPreferencesStorage(),
  );
  await languageController.load();
  runApp(App(languageController: languageController));
}
