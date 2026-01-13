import 'translator_service.dart';

/// Implementation of [TranslatorService].
///
/// Provides Laravel-style translations with `:param` placeholder support.
class TranslatorServiceImpl implements TranslatorService {
  /// All translations indexed by locale code.
  final Map<String, Map<String, String>> _translations;

  /// Current locale code.
  String _currentLocale;

  /// Fallback locale code (used when translation is missing).
  final String _fallbackLocale;

  /// Creates a new translator with the given translations.
  ///
  /// [translations] - Map of locale codes to translation maps.
  /// [initialLocale] - Initial locale to use (default: 'en').
  /// [fallbackLocale] - Fallback locale when translation is missing (default: 'en').
  TranslatorServiceImpl({
    required Map<String, Map<String, String>> translations,
    String initialLocale = 'en',
    String fallbackLocale = 'en',
  })  : _translations = translations,
        _currentLocale = initialLocale,
        _fallbackLocale = fallbackLocale;

  @override
  String translate(String key, [Map<String, String>? params]) {
    // Try current locale first
    String? result = _translations[_currentLocale]?[key];

    // Try fallback locale if not found
    if (result == null && _currentLocale != _fallbackLocale) {
      result = _translations[_fallbackLocale]?[key];
    }

    // Return key if translation not found
    if (result == null) {
      return key;
    }

    // Replace parameters (Laravel-style :param)
    if (params != null && params.isNotEmpty) {
      params.forEach((paramKey, paramValue) {
        result = result!.replaceAll(':$paramKey', paramValue);
      });
    }

    return result!;
  }

  @override
  String t(String key, [Map<String, String>? params]) => translate(key, params);

  @override
  String get currentLocale => _currentLocale;

  @override
  void setLocale(String locale) {
    if (_translations.containsKey(locale)) {
      _currentLocale = locale;
    }
  }

  @override
  List<String> get supportedLocales => _translations.keys.toList();

  @override
  bool hasTranslation(String key) {
    return _translations[_currentLocale]?.containsKey(key) ?? false;
  }

  @override
  Map<String, String> get allTranslations =>
      Map.unmodifiable(_translations[_currentLocale] ?? {});

  /// Adds or updates translations for a locale.
  ///
  /// Useful for dynamically loading translations.
  void addTranslations(String locale, Map<String, String> translations) {
    _translations[locale] = {
      ...?_translations[locale],
      ...translations,
    };
  }

  /// Removes all translations for a locale.
  void removeLocale(String locale) {
    _translations.remove(locale);
  }
}