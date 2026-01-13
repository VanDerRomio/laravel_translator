/// Laravel-style translation system for Flutter.
///
/// Simple, fast, and familiar syntax with `tr()` function and `:param` placeholders.
///
/// ## Quick Start
///
/// ```dart
/// import 'package:laravel_translator/laravel_translator.dart';
///
/// // Initialize with your translations
/// void main() {
///   Translator.init(
///     initialLocale: 'en',
///     translations: {
///       'en': {
///         'common.hello': 'Hello, :name!',
///         'common.save': 'Save',
///       },
///       'pl': {
///         'common.hello': 'Cześć, :name!',
///         'common.save': 'Zapisz',
///       },
///     },
///   );
///
///   runApp(MyApp());
/// }
///
/// // Use anywhere in your app
/// Text(tr('common.hello', {'name': 'John'}))  // "Hello, John!"
/// Text(tr('common.save'))                      // "Save"
///
/// // Change locale
/// Translator.instance.setLocale('pl');
/// ```
library laravel_translator;

export 'src/translator_service.dart';
export 'src/translator_impl.dart';
export 'src/translator.dart';