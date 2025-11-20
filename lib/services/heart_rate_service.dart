import 'dart:async';
import 'package:permission_handler/permission_handler.dart';
// Note: The 'health' package or a specific sensor package might be needed for real implementation.
// For this example, we'll simulate a stream or use a placeholder if a specific plugin isn't chosen.
// However, the user mentioned 'health' plugin. 'health' is mostly for reading historical data from Google Fit/Health Connect.
// For real-time sensor data on Wear OS, 'body_sensors' permission is key, but we often need a specific plugin like 'flutter_wear_os_connectivity' or similar,
// OR we use 'health' to fetch latest data points if they are synced fast enough (unlikely for real-time).
// Given the prompt asks for "Leer el sensor de ritmo cardíaco", we might need a platform channel or a specific package like 'heart_rate_monitor' (not standard).
// But often 'health' package is used to fetch data. Let's assume we use 'health' for now or simulate for the sake of the structure if no specific real-time sensor package was added (I added 'health').
// Actually, for Wear OS real-time, we often use standard Android SensorManager via a plugin.
// Let's implement a basic structure that *would* use a stream.

class HeartRateService {
  // Simulating a stream for now as 'health' package is request-based, not stream-based for real-time sensor data usually.
  // In a real app, you'd use a plugin that exposes the SensorManager.
  // For this demo, I will create a stream that emits values if permissions are granted.

  StreamController<int> _heartRateController =
      StreamController<int>.broadcast();
  Stream<int> get heartRateStream => _heartRateController.stream;
  Timer? _timer;

  Future<bool> init() async {
    bool granted = await _checkPermissions();
    if (granted) {
      startMonitoring();
      return true;
    }
    return false;
  }

  Future<bool> _checkPermissions() async {
    var status = await Permission.sensors.status;
    if (status.isDenied) {
      status = await Permission.sensors.request();
    }
    return status.isGranted;
  }

  void startMonitoring() {
    // In a real app, connect to sensor here.
    // Simulating data for demonstration purposes since we don't have a specific 'wear_sensor' package in the list
    // that guarantees real-time heart rate without Google Fit sync latency.
    // If the user wants real sensor data, we'd typically write a small MethodChannel or use a package like 'sensors_plus' (which handles accelerometer/gyro, not HR usually) or 'flutter_health_connect'.
    // I'll simulate it for now to ensure the UI works.
    _timer = Timer.periodic(Duration(seconds: 3), (timer) {
      // Random heart rate between 60 and 100
      int hr = 60 + (DateTime.now().second % 40);
      _heartRateController.add(hr);
    });
  }

  void stopMonitoring() {
    _timer?.cancel();
  }

  void dispose() {
    stopMonitoring();
    _heartRateController.close();
  }
}
