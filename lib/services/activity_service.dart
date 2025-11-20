import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';

class ActivityService {
  final Health _health = Health();

  // Health data types we want to access
  static final List<HealthDataType> types = [
    HealthDataType.STEPS,
    HealthDataType.ACTIVE_ENERGY_BURNED,
    HealthDataType.DISTANCE_DELTA,
    HealthDataType.HEART_RATE,
  ];

  // Permissions for each data type
  static final List<HealthDataAccess> permissions = [
    HealthDataAccess.READ,
    HealthDataAccess.READ,
    HealthDataAccess.READ,
    HealthDataAccess.READ,
  ];

  Future<bool> requestPermissions() async {
    // Request activity recognition permission
    var activityStatus = await Permission.activityRecognition.status;
    if (activityStatus.isDenied) {
      activityStatus = await Permission.activityRecognition.request();
    }

    // Request sensors permission for heart rate
    var sensorsStatus = await Permission.sensors.status;
    if (sensorsStatus.isDenied) {
      sensorsStatus = await Permission.sensors.request();
    }

    // Request health data permissions
    bool healthPermissions = false;
    try {
      healthPermissions = await _health.requestAuthorization(
        types,
        permissions: permissions,
      );
    } catch (e) {
      print('Error requesting health permissions: $e');
    }

    return activityStatus.isGranted && healthPermissions;
  }

  Future<int> getDailySteps() async {
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);

      List<HealthDataPoint> healthData = await _health.getHealthDataFromTypes(
        startTime: midnight,
        endTime: now,
        types: [HealthDataType.STEPS],
      );

      if (healthData.isEmpty) {
        return 0;
      }

      // Sum all step counts for today
      int totalSteps = 0;
      for (var point in healthData) {
        if (point.value is NumericHealthValue) {
          totalSteps += (point.value as NumericHealthValue).numericValue
              .toInt();
        }
      }

      return totalSteps;
    } catch (e) {
      print('Error getting daily steps: $e');
      return 0;
    }
  }

  Future<double> getDailyCalories() async {
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);

      List<HealthDataPoint> healthData = await _health.getHealthDataFromTypes(
        startTime: midnight,
        endTime: now,
        types: [HealthDataType.ACTIVE_ENERGY_BURNED],
      );

      if (healthData.isEmpty) {
        return 0.0;
      }

      // Sum all calories burned for today
      double totalCalories = 0.0;
      for (var point in healthData) {
        if (point.value is NumericHealthValue) {
          totalCalories += (point.value as NumericHealthValue).numericValue;
        }
      }

      return totalCalories;
    } catch (e) {
      print('Error getting daily calories: $e');
      return 0.0;
    }
  }

  Future<double> getDailyDistance() async {
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);

      List<HealthDataPoint> healthData = await _health.getHealthDataFromTypes(
        startTime: midnight,
        endTime: now,
        types: [HealthDataType.DISTANCE_DELTA],
      );

      if (healthData.isEmpty) {
        return 0.0;
      }

      // Sum all distance for today (in meters)
      double totalDistance = 0.0;
      for (var point in healthData) {
        if (point.value is NumericHealthValue) {
          totalDistance += (point.value as NumericHealthValue).numericValue;
        }
      }

      return totalDistance;
    } catch (e) {
      print('Error getting daily distance: $e');
      return 0.0;
    }
  }

  Future<int> getLatestHeartRate() async {
    try {
      final now = DateTime.now();
      final oneHourAgo = now.subtract(const Duration(hours: 1));

      List<HealthDataPoint> healthData = await _health.getHealthDataFromTypes(
        startTime: oneHourAgo,
        endTime: now,
        types: [HealthDataType.HEART_RATE],
      );

      if (healthData.isEmpty) {
        return 0;
      }

      // Get the most recent heart rate
      healthData.sort((a, b) => b.dateFrom.compareTo(a.dateFrom));
      if (healthData.first.value is NumericHealthValue) {
        return (healthData.first.value as NumericHealthValue).numericValue
            .toInt();
      }

      return 0;
    } catch (e) {
      print('Error getting heart rate: $e');
      return 0;
    }
  }

  Future<List<HealthDataPoint>> getStepsHistory({required int days}) async {
    try {
      final now = DateTime.now();
      final startDate = now.subtract(Duration(days: days));

      List<HealthDataPoint> healthData = await _health.getHealthDataFromTypes(
        startTime: startDate,
        endTime: now,
        types: [HealthDataType.STEPS],
      );

      return healthData;
    } catch (e) {
      print('Error getting steps history: $e');
      return [];
    }
  }

  Future<List<HealthDataPoint>> getHeartRateHistory({required int days}) async {
    try {
      final now = DateTime.now();
      final startDate = now.subtract(Duration(days: days));

      List<HealthDataPoint> healthData = await _health.getHealthDataFromTypes(
        startTime: startDate,
        endTime: now,
        types: [HealthDataType.HEART_RATE],
      );

      return healthData;
    } catch (e) {
      print('Error getting heart rate history: $e');
      return [];
    }
  }
}
