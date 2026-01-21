import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../core/services/storage_service.dart';
import '../../../core/services/tz_service.dart';
import '../data/timezone_repository.dart';

class ConverterController extends GetxController {
  final _tzRepo = TimezoneRepository();
  final _storage = Get.find<StorageService>();

  final Rx<DateTime> baseDateTime = DateTime.now().obs;
  final RxString fromTimezone = 'UTC'.obs;
  final RxString toTimezone = 'UTC'.obs;
  
  final RxList<String> favoriteTimezones = <String>[].obs;
  final RxList<String> recentTimezones = <String>[].obs;
  
  final RxMap<String, String> myWorkingHours = <String, String>{}.obs;
  final RxMap<String, String> clientWorkingHours = <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }

  void _loadSettings() {
    favoriteTimezones.value = _storage.getFavoriteTimezones();
    recentTimezones.value = _storage.getRecentTimezones();
    myWorkingHours.value = _storage.getWorkingHours('my_hours');
    clientWorkingHours.value = _storage.getWorkingHours('client_hours');
    
    // Set default timezones
    final local = tz.local.name;
    fromTimezone.value = local;
  }

  void setBaseDateTime(DateTime dateTime) {
    baseDateTime.value = dateTime;
  }

  void setNow() {
    baseDateTime.value = DateTime.now();
  }

  void setFromTimezone(String timezone) {
    fromTimezone.value = timezone;
    _storage.addRecentTimezone(timezone);
    _loadSettings();
  }

  void setToTimezone(String timezone) {
    toTimezone.value = timezone;
    _storage.addRecentTimezone(timezone);
    _loadSettings();
  }

  void swapTimezones() {
    final temp = fromTimezone.value;
    fromTimezone.value = toTimezone.value;
    toTimezone.value = temp;
  }

  void toggleFavorite(String timezone) async {
    await _storage.toggleFavoriteTimezone(timezone);
    _loadSettings();
  }

  bool isFavorite(String timezone) {
    return favoriteTimezones.contains(timezone);
  }

  tz.TZDateTime getConvertedDateTime() {
    return TzService.convertToTimezone(baseDateTime.value, toTimezone.value);
  }

  String getFromOffset() {
    return TzService.getUtcOffset(fromTimezone.value, baseDateTime.value);
  }

  String getToOffset() {
    final converted = getConvertedDateTime();
    return TzService.getUtcOffset(toTimezone.value, converted);
  }

  int getDayDifference() {
    final from = TzService.convertToTimezone(baseDateTime.value, fromTimezone.value);
    final to = getConvertedDateTime();
    return TzService.getDayDifference(from, to);
  }

  List<Map<String, String>> getOverlapWindows() {
    return TzService.getOverlapWindows(
      myTimezone: fromTimezone.value,
      clientTimezone: toTimezone.value,
      myStartTime: myWorkingHours['start'] ?? '09:00',
      myEndTime: myWorkingHours['end'] ?? '18:00',
      clientStartTime: clientWorkingHours['start'] ?? '09:00',
      clientEndTime: clientWorkingHours['end'] ?? '18:00',
    );
  }

  Future<void> updateMyWorkingHours(TimeOfDay start, TimeOfDay end) async {
    final startStr = '${start.hour.toString().padLeft(2, '0')}:${start.minute.toString().padLeft(2, '0')}';
    final endStr = '${end.hour.toString().padLeft(2, '0')}:${end.minute.toString().padLeft(2, '0')}';
    await _storage.saveWorkingHours('my_hours', startStr, endStr);
    _loadSettings();
  }

  Future<void> updateClientWorkingHours(TimeOfDay start, TimeOfDay end) async {
    final startStr = '${start.hour.toString().padLeft(2, '0')}:${start.minute.toString().padLeft(2, '0')}';
    final endStr = '${end.hour.toString().padLeft(2, '0')}:${end.minute.toString().padLeft(2, '0')}';
    await _storage.saveWorkingHours('client_hours', startStr, endStr);
    _loadSettings();
  }

  List<Map<String, String>> getTimezones() {
    return _tzRepo.getTimezones();
  }

  List<Map<String, String>> searchTimezones(String query) {
    return _tzRepo.searchTimezones(query);
  }
}
