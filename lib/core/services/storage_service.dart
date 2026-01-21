import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/client_model.dart';
import '../models/meeting_model.dart';

class StorageService extends GetxService {
  static const String _clientsBox = 'clients';
  static const String _meetingsBox = 'meetings';
  static const String _settingsBox = 'settings';

  late Box<ClientModel> _clients;
  late Box<MeetingModel> _meetings;
  late Box<dynamic> _settings;

  Future<StorageService> init() async {
    _clients = await Hive.openBox<ClientModel>(_clientsBox);
    _meetings = await Hive.openBox<MeetingModel>(_meetingsBox);
    _settings = await Hive.openBox(_settingsBox);
    return this;
  }

  // Clients
  Box<ClientModel> get clientsBox => _clients;

  Future<void> saveClient(ClientModel client) async {
    await _clients.put(client.id, client);
  }

  Future<void> deleteClient(String id) async {
    await _clients.delete(id);
  }

  ClientModel? getClient(String id) {
    return _clients.get(id);
  }

  List<ClientModel> getAllClients() {
    return _clients.values.toList();
  }

  // Meetings
  Box<MeetingModel> get meetingsBox => _meetings;

  Future<void> saveMeeting(MeetingModel meeting) async {
    await _meetings.put(meeting.id, meeting);
  }

  Future<void> deleteMeeting(String id) async {
    await _meetings.delete(id);
  }

  MeetingModel? getMeeting(String id) {
    return _meetings.get(id);
  }

  List<MeetingModel> getAllMeetings() {
    return _meetings.values.toList();
  }

  List<MeetingModel> getMeetingsByClientId(String clientId) {
    return _meetings.values.where((m) => m.clientId == clientId).toList();
  }

  // Settings
  Future<void> saveSetting(String key, dynamic value) async {
    await _settings.put(key, value);
  }

  dynamic getSetting(String key, {dynamic defaultValue}) {
    return _settings.get(key, defaultValue: defaultValue);
  }

  // Favorites
  List<String> getFavoriteTimezones() {
    final favorites = _settings.get('favorite_timezones');
    if (favorites == null) return [];
    return List<String>.from(favorites as List);
  }

  Future<void> saveFavoriteTimezones(List<String> timezones) async {
    await _settings.put('favorite_timezones', timezones);
  }

  Future<void> toggleFavoriteTimezone(String timezone) async {
    final favorites = getFavoriteTimezones();
    if (favorites.contains(timezone)) {
      favorites.remove(timezone);
    } else {
      favorites.add(timezone);
    }
    await saveFavoriteTimezones(favorites);
  }

  // Recent timezones
  List<String> getRecentTimezones() {
    final recent = _settings.get('recent_timezones');
    if (recent == null) return [];
    return List<String>.from(recent as List);
  }

  Future<void> addRecentTimezone(String timezone) async {
    final recent = getRecentTimezones();
    recent.remove(timezone); // Remove if exists
    recent.insert(0, timezone); // Add to front
    if (recent.length > 5) {
      recent.removeLast();
    }
    await _settings.put('recent_timezones', recent);
  }

  // Working hours
  Map<String, String> getWorkingHours(String key) {
    final hours = _settings.get(key);
    if (hours == null) {
      return {'start': '09:00', 'end': '18:00'};
    }
    return Map<String, String>.from(hours as Map);
  }

  Future<void> saveWorkingHours(String key, String start, String end) async {
    await _settings.put(key, {'start': start, 'end': end});
  }
}
