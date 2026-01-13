/// Abstract interface for translation service.
///
/// Follows Clean Architecture principles - this interface belongs to the domain layer.
/// Implementations can be injected via dependency injection.
abstract class TranslatorService {
  /// Translates a key to the current locale.
  ///
  /// Parameters in the translation string use Laravel-style `:param` syntax.
  ///
  /// Example:
  /// ```dart
  /// // Translation: 'messages.welcome': 'Welcome, :name!'
  /// translate('messages.welcome', {'name': 'John'}) // Returns: "Welcome, John!"
  /// ```
  ///
  /// If the key is not found, returns the key itself.
  String translate(String key, [Map<String, String>? params]);

  /// Shorthand for [translate].
  String t(String key, [Map<String, String>? params]);

  /// Returns the current locale code (e.g., 'en', 'pl').
  String get currentLocale;

  /// Sets the current locale.
  ///
  /// If the locale is not supported, it will be ignored.
  void setLocale(String locale);

  /// Returns list of supported locale codes.
  List<String> get supportedLocales;

  /// Checks if a translation exists for the given key.
  bool hasTranslation(String key);

  /// Returns all translations for the current locale.
  Map<String, String> get allTranslations;
}