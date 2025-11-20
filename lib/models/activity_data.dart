class ActivityData {
  final int steps;
  final double calories;
  final double distance;
  final int heartRate;

  ActivityData({
    this.steps = 0,
    this.calories = 0.0,
    this.distance = 0.0,
    this.heartRate = 0,
  });

  ActivityData copyWith({
    int? steps,
    double? calories,
    double? distance,
    int? heartRate,
  }) {
    return ActivityData(
      steps: steps ?? this.steps,
      calories: calories ?? this.calories,
      distance: distance ?? this.distance,
      heartRate: heartRate ?? this.heartRate,
    );
  }
}
