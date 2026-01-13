import 'package:flutter/widgets.dart';
import 'translator_impl.dart';
import 'translator_service.dart';

/// Global translator singleton.
///
/// Provides easy access to translations from anywhere in the app.
///
/// ## Initialization
///
/// Call [init] once at app startup:
/// ```dart
/// Translator.init(
///   initialLocale: 'en',
///   translations: {
///     'en': EnglishTranslations.map,
///     'pl': PolishTranslations.map,
///   },
/// );
/// ```
///
/// ## Usage
///
/// Use the global [tr] function:
/// ```dart
/// tr('common.save')                    // "Save"
/// tr('messages.hello', {'name': 'John'}) // "Hello, John!"
/// ```
///
/// Or access the singleton directly:
/// ```dart
/// Translator.instance.translate('common.save')
/// Translator.instance.setLocale('pl')
/// ```
class Translator implements TranslatorService {
  static Translator? _instance;
  late final TranslatorServiceImpl _impl;

  Translator._internal({
    required Map<String, Map<String, String>> translations,
    required String initialLocale,
    String fallbackLocale = 'en',
  }) {
    _impl = TranslatorServiceImpl(
      translations: translations,
      initialLocale: initialLocale,
      fallbackLocale: fallbackLocale,
    );
  }

  /// Returns the singleton instance.
  ///
  /// Throws if [init] has not been called.
  static Translator get instance {
    if (_instance == null) {
      throw StateError(
        'Translator not initialized. Call Translator.init() first.',
      );
    }
    return _instance!;
  }

  /// Initializes the translator singleton.
  ///
  /// Must be called once before using [tr] or [instance].
  ///
  /// [translations] - Map of locale codes to translation maps.
  /// [initialLocale] - Initial locale to use.
  /// [fallbackLocale] - Fallback locale when translation is missing (default: 'en').
  static void init({
    required Map<String, Map<String, String>> translations,
    required String initialLocale,
    String fallbackLocale = 'en',
  }) {
    _instance = Translator._internal(
      translations: translations,
      initialLocale: initialLocale,
      fallbackLocale: fallbackLocale,
    );
  }

  /// Resets the singleton (useful for testing).
  static void reset() {
    _instance = null;
  }

  /// Checks if translator is initialized.
  static bool get isInitialized => _instance != null;

  @override
  String translate(String key, [Map<String, String>? params]) =>
      _impl.translate(key, params);

  @override
  String t(String key, [Map<String, String>? params]) =>
      _impl.t(key, params);

  @override
  String get currentLocale => _impl.currentLocale;

  @override
  void setLocale(String locale) => _impl.setLocale(locale);

  @override
  List<String> get supportedLocales => _impl.supportedLocales;

  @override
  bool hasTranslation(String key) => _impl.hasTranslation(key);

  @override
  Map<String, String> get allTranslations => _impl.allTranslations;

  /// Adds translations dynamically.
  void addTranslations(String locale, Map<String, String> translations) =>
      _impl.addTranslations(locale, translations);
}

/// Global translation function.
///
/// Shorthand for `Translator.instance.translate()`.
///
/// ## Usage
///
/// ```dart
/// tr('common.save')                      // "Save"
/// tr('messages.hello', {'name': 'John'}) // "Hello, John!"
/// ```
///
/// Parameters use Laravel-style `:param` syntax in translation strings:
/// ```dart
/// // Translation: 'messages.welcome': 'Welcome, :name! You have :count messages.'
/// tr('messages.welcome', {'name': 'John', 'count': '5'})
/// // Returns: "Welcome, John! You have 5 messages."
/// ```
String tr(String key, [Map<String, String>? params]) {
  return Translator.instance.translate(key, params);
}

/// BuildContext extension for translations.
///
/// Provides convenient access to translations via context:
/// ```dart
/// context.tr('common.save')
/// context.translate('messages.hello', {'name': 'John'})
/// context.setLocale('pl')
/// ```
extension TranslatorContextExtension on BuildContext {
  /// Translates a key using the global translator.
  String tr(String key, [Map<String, String>? params]) {
    return Translator.instance.translate(key, params);
  }

  /// Alias for [tr].
  String translate(String key, [Map<String, String>? params]) {
    return Translator.instance.translate(key, params);
  }

  /// Sets the current locale.
  void setLocale(String locale) {
    Translator.instance.setLocale(locale);
  }

  /// Returns the current locale code.
  String get currentLocale => Translator.instance.currentLocale;
}

/// Mixin for widgets that need translation access.
///
/// Provides [t] method for quick translations:
/// ```dart
/// class MyWidget extends StatelessWidget with TranslatorMixin {
///   @override
///   Widget build(BuildContext context) {
///     return Text(t('common.save'));
///   }
/// }
/// ```
mixin TranslatorMixin {
  /// Translates a key.
  String t(String key, [Map<String, String>? params]) {
    return Translator.instance.translate(key, params);
  }
}