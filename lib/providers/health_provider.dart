import 'dart:async';
import 'package:flutter/material.dart';
import 'package:wear_os/models/activity_data.dart';
import 'package:wear_os/services/activity_service.dart';
import 'package:wear_os/services/heart_rate_service.dart';
import 'package:wear_os/services/step_counter_service.dart';

class HealthProvider with ChangeNotifier {
  final StepCounterService _stepCounterService = StepCounterService();
  final HeartRateService _heartRateService = HeartRateService();
  final ActivityService _activityService = ActivityService();

  ActivityData _data = ActivityData();
  ActivityData get data => _data;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  StreamSubscription? _stepSubscription;
  StreamSubscription? _heartRateSubscription;
  Timer? _refreshTimer;

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    // Request all permissions
    await _activityService.requestPermissions();
    await _stepCounterService.init();
    await _heartRateService.init();

    // Initial fetch
    await refreshData();

    // Listen to step count stream
    _stepSubscription = _stepCounterService.stepCountStream?.listen((event) {
      _data = _data.copyWith(steps: event.steps);
      notifyListeners();
    });

    // Listen to heart rate stream
    _heartRateSubscription = _heartRateService.heartRateStream.listen((hr) {
      _data = _data.copyWith(heartRate: hr);
      notifyListeners();
    });

    // Refresh data every 5 minutes
    _refreshTimer = Timer.periodic(const Duration(minutes: 5), (timer) {
      refreshData();
    });

    _isLoading = false;
    notifyListeners();
  }

  Future<void> refreshData() async {
    try {
      // Fetch all data from health services
      final steps = await _activityService.getDailySteps();
      final calories = await _activityService.getDailyCalories();
      final distance = await _activityService.getDailyDistance();
      final heartRate = await _activityService.getLatestHeartRate();

      _data = _data.copyWith(
        // Only update steps if Health Connect has data, otherwise keep current value from pedometer
        steps: steps > 0 ? steps : _data.steps,
        calories: calories,
        distance: distance,
        heartRate: heartRate > 0 ? heartRate : _data.heartRate,
      );

      notifyListeners();
    } catch (e) {
      print('Error refreshing data: $e');
    }
  }

  Future<void> measureHeartRate() async {
    // This would trigger a manual heart rate measurement
    // For now, it just refreshes the latest value
    try {
      final heartRate = await _activityService.getLatestHeartRate();
      if (heartRate > 0) {
        _data = _data.copyWith(heartRate: heartRate);
        notifyListeners();
      }
    } catch (e) {
      print('Error measuring heart rate: $e');
    }
  }

  @override
  void dispose() {
    _stepSubscription?.cancel();
    _heartRateSubscription?.cancel();
    _refreshTimer?.cancel();
    _heartRateService.dispose();
    super.dispose();
  }
}
