# Laravel Translator

Laravel-style translation system for Flutter. Simple, fast, and familiar syntax with `tr()` function and `:param` placeholders.

## Features

- **Laravel-style syntax** - Familiar `:param` placeholder syntax
- **Global `tr()` function** - Use translations anywhere without context
- **Multiple locales** - Easy locale switching at runtime
- **Fallback support** - Automatic fallback to default locale
- **Clean Architecture ready** - Interface for dependency injection
- **Lightweight** - No external dependencies

## Installation

### Git dependency

```yaml
dependencies:
  laravel_translator:
    git:
      url: https://github.com/your-username/laravel_translator.git
      ref: main
```

### Local path

```yaml
dependencies:
  laravel_translator:
    path: ../packages/laravel_translator
```

## Quick Start

### 1. Define your translations

```dart
// lib/translations/en_translations.dart
abstract final class EnTranslations {
  static const Map<String, String> map = {
    'common.save': 'Save',
    'common.cancel': 'Cancel',
    'common.loading': 'Loading...',
    'messages.welcome': 'Welcome, :name!',
    'messages.items_count': 'You have :count items',
    'errors.network': 'No internet connection',
  };
}

// lib/translations/pl_translations.dart
abstract final class PlTranslations {
  static const Map<String, String> map = {
    'common.save': 'Zapisz',
    'common.cancel': 'Anuluj',
    'common.loading': 'Ładowanie...',
    'messages.welcome': 'Witaj, :name!',
    'messages.items_count': 'Masz :count elementów',
    'errors.network': 'Brak połączenia z internetem',
  };
}
```

### 2. Initialize at app startup

```dart
import 'package:laravel_translator/laravel_translator.dart';

void main() {
  Translator.init(
    initialLocale: 'en',
    fallbackLocale: 'en',
    translations: {
      'en': EnTranslations.map,
      'pl': PlTranslations.map,
    },
  );

  runApp(MyApp());
}
```

### 3. Use anywhere in your app

```dart
import 'package:laravel_translator/laravel_translator.dart';

// Global function - works anywhere
Text(tr('common.save'))                      // "Save"
Text(tr('messages.welcome', {'name': 'John'})) // "Welcome, John!"

// With BuildContext extension
Text(context.tr('common.cancel'))

// With mixin
class MyWidget extends StatelessWidget with TranslatorMixin {
  @override
  Widget build(BuildContext context) {
    return Text(t('common.loading'));
  }
}

// Change locale
Translator.instance.setLocale('pl');
// or
context.setLocale('pl');
```

## API Reference

### Global function

```dart
String tr(String key, [Map<String, String>? params])
```

### Translator singleton

```dart
// Initialize
Translator.init(
  translations: {...},
  initialLocale: 'en',
  fallbackLocale: 'en',
);

// Access instance
Translator.instance.translate('key', {'param': 'value'});
Translator.instance.t('key');  // shorthand
Translator.instance.setLocale('pl');
Translator.instance.currentLocale;  // 'pl'
Translator.instance.supportedLocales;  // ['en', 'pl']
Translator.instance.hasTranslation('key');  // true/false

// Add translations dynamically
Translator.instance.addTranslations('de', GermanTranslations.map);
```

### BuildContext extension

```dart
context.tr('key', {'param': 'value'})
context.translate('key')  // alias
context.setLocale('en')
context.currentLocale  // 'en'
```

### TranslatorMixin

```dart
class MyWidget extends StatelessWidget with TranslatorMixin {
  Widget build(BuildContext context) {
    return Text(t('key'));  // provided by mixin
  }
}
```

### TranslatorService interface

For dependency injection:

```dart
abstract class TranslatorService {
  String translate(String key, [Map<String, String>? params]);
  String t(String key, [Map<String, String>? params]);
  String get currentLocale;
  void setLocale(String locale);
  List<String> get supportedLocales;
  bool hasTranslation(String key);
  Map<String, String> get allTranslations;
}
```

## Translation Key Conventions

Use dot notation for organizing keys:

```dart
'common.save'           // Common UI elements
'common.cancel'
'auth.login_button'     // Feature-specific
'auth.login_error'
'home.welcome_message'
'errors.network'        // Error messages
'validation.required'   // Validation messages
```

## Parameter Syntax

Use `:param` syntax (Laravel-style):

```dart
// Definition
'messages.greeting': 'Hello, :name! You have :count new messages.'

// Usage
tr('messages.greeting', {
  'name': 'John',
  'count': '5',
})
// Result: "Hello, John! You have 5 new messages."
```

**Note:** All parameter values must be strings.

## License

MIT License