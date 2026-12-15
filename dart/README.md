# Trivia Generator API - Dart/Flutter Client

Trivia Generator is a trivia and quiz API that serves random trivia questions complete with multiple-choice options and the correct answer. Paid plans can filter questions across topics like history, science, geography, and pop culture.

[![pub package](https://img.shields.io/pub/v/apiverve_trivia.svg)](https://pub.dev/packages/apiverve_trivia)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Trivia Generator API](https://apiverve.com/marketplace/trivia?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_trivia: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_trivia/apiverve_trivia.dart';

void main() async {
  final client = TriviaClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'category': 'general'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "question": "This president, who is often called the Great Emancipator, was the first US President to impose an income tax.",
    "answer": "Lincoln",
    "options": [
      "A Wilson",
      "B Hayes",
      "C Lincoln",
      "D Jackson"
    ],
    "answerIndex": 2,
    "answerLetter": "C",
    "category": "general"
  }
}
```

## API Reference

- **API Home:** [Trivia Generator API](https://apiverve.com/marketplace/trivia?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/trivia](https://docs.apiverve.com/ref/trivia?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
