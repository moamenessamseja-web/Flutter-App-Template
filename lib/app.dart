import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'data/language_controller.dart';
import 'domain/language.dart';
import 'ui/strings.dart';

class App extends StatelessWidget {
  const App({super.key, required this.languageController});

  final LanguageController languageController;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: languageController,
      builder: (context, _) {
        final language = languageController.language;
        return MaterialApp(
          onGenerateTitle: (context) => S.of(context).appName,
          debugShowCheckedModeBanner: false,
          locale: Locale(language.code),
          supportedLocales: const [Locale('ar'), Locale('en')],
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Builder(
            builder: (context) {
              final strings = S.of(context);
              return Scaffold(
                body: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(strings.hello),
                      const SizedBox(height: 16),
                      Text(strings.language),
                      DropdownButton<AppLanguage>(
                        key: const ValueKey('language-selector'),
                        value: language,
                        items: [
                          DropdownMenuItem(
                            value: AppLanguage.arabic,
                            child: Text(strings.arabic),
                          ),
                          DropdownMenuItem(
                            value: AppLanguage.english,
                            child: Text(strings.english),
                          ),
                        ],
                        onChanged: (selected) async {
                          if (selected == null) return;
                          try {
                            await languageController.setLanguage(selected);
                          } catch (_) {
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(strings.languageSaveFailed),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
