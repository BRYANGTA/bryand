import 'dart:async';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';

class StepCounterService {
  Stream<StepCount>? _stepCountStream;
  Stream<PedestrianStatus>? _pedestrianStatusStream;

  Stream<StepCount>? get stepCountStream => _stepCountStream;
  Stream<PedestrianStatus>? get pedestrianStatusStream =>
      _pedestrianStatusStream;

  Future<bool> init() async {
    bool granted = await _checkPermissions();
    if (granted) {
      _stepCountStream = Pedometer.stepCountStream;
      _pedestrianStatusStream = Pedometer.pedestrianStatusStream;
      return true;
    }
    return false;
  }

  Future<bool> _checkPermissions() async {
    var status = await Permission.activityRecognition.status;
    if (status.isDenied) {
      status = await Permission.activityRecognition.request();
    }
    return status.isGranted;
  }
}
