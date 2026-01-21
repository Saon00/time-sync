import 'timezone_seed.dart';

class TimezoneRepository {
  List<Map<String, String>> getTimezones() {
    return TimezoneSeed.timezones;
  }

  List<Map<String, String>> searchTimezones(String query) {
    if (query.isEmpty) {
      return getTimezones();
    }

    final lowerQuery = query.toLowerCase();
    return getTimezones().where((tz) {
      final name = tz['name']!.toLowerCase();
      final zone = tz['zone']!.toLowerCase();
      return name.contains(lowerQuery) || zone.contains(lowerQuery);
    }).toList();
  }

  String? getTimezoneNameByZone(String zone) {
    try {
      final tz = getTimezones().firstWhere((t) => t['zone'] == zone);
      return tz['name'];
    } catch (e) {
      return zone;
    }
  }
}
