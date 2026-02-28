import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/alarm_model.dart';
import '../services/notification_service.dart';

class AlarmProvider extends ChangeNotifier {
  List<AlarmModel> _alarms = [];
  final NotificationService _notificationService = NotificationService();

  List<AlarmModel> get alarms => _alarms;

  Future<void> loadAlarms() async {
    final prefs = await SharedPreferences.getInstance();
    final alarmsString = prefs.getString('alarms');
    if (alarmsString != null) {
      final List<dynamic> jsonList = jsonDecode(alarmsString);
      _alarms = jsonList.map((e) => AlarmModel.fromJson(e)).toList();
      notifyListeners();
    }
  }

  Future<void> saveAlarms() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = _alarms.map((e) => e.toJson()).toList();
    await prefs.setString('alarms', jsonEncode(jsonList));
  }

  void addAlarm(DateTime time) {
    // Generate a unique ID
    final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final newAlarm = AlarmModel(id: id, time: time);

    _alarms.add(newAlarm);
    _alarms.sort((a, b) => a.time.compareTo(b.time));

    _notificationService.scheduleAlarm(newAlarm);
    saveAlarms();
    notifyListeners();
  }

  void toggleAlarm(int id, bool isEnabled) {
    final index = _alarms.indexWhere((a) => a.id == id);
    if (index != -1) {
      _alarms[index] = _alarms[index].copyWith(isEnabled: isEnabled);
      if (isEnabled) {
        _notificationService.scheduleAlarm(_alarms[index]);
      } else {
        _notificationService.cancelAlarm(id);
      }
      saveAlarms();
      notifyListeners();
    }
  }

  void removeAlarm(int id) {
    _alarms.removeWhere((a) => a.id == id);
    _notificationService.cancelAlarm(id);
    saveAlarms();
    notifyListeners();
  }
}
