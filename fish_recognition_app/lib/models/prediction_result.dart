// lib/models/prediction_result.dart
class PredictionResult {
  final String? prediction;
  final double confidence;
  final List<double>? probabilities;
  final String? message;

  PredictionResult({
    required this.prediction,
    required this.confidence,
    this.probabilities,
    this.message,
  });

  factory PredictionResult.fromJson(Map<String, dynamic> json) {
    return PredictionResult(
      prediction: json['prediction'],
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
      probabilities: (json['probabilities'] as List?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      message: json['message'],
    );
  }
}
