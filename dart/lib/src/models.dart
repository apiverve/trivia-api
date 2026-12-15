/// Response models for the Trivia Generator API.

/// API Response wrapper.
class TriviaResponse {
  final String status;
  final dynamic error;
  final TriviaData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TriviaResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TriviaResponse.fromJson(Map<String, dynamic> json) => TriviaResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TriviaData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Trivia Generator API.

class TriviaData {
  String? question;
  String? answer;
  List<String>? options;
  num? answerIndex;
  String? answerLetter;
  String? category;

  TriviaData({
    this.question,
    this.answer,
    this.options,
    this.answerIndex,
    this.answerLetter,
    this.category,
  });

  factory TriviaData.fromJson(Map<String, dynamic> json) => TriviaData(
      question: json['question'],
      answer: json['answer'],
      options: (json['options'] as List?)?.cast<String>(),
      answerIndex: json['answerIndex'],
      answerLetter: json['answerLetter'],
      category: json['category'],
    );
}

class TriviaRequest {
  String? category;

  TriviaRequest({
    this.category,
  });

  Map<String, dynamic> toJson() => {
      if (category != null) 'category': category,
    };
}
