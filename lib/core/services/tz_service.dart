import 'package:timezone/timezone.dart' as tz;

class TzService {
  static late tz.Location _localLocation;

  static void initialize() {
    _localLocation = tz.local;
  }

  static tz.Location get localLocation => _localLocation;

  static tz.TZDateTime convertToTimezone(DateTime dateTime, String timezone) {
    final location = tz.getLocation(timezone);
    return tz.TZDateTime.from(dateTime, location);
  }

  static String getUtcOffset(String timezone, [DateTime? dateTime]) {
    final location = tz.getLocation(timezone);
    final now = dateTime ?? DateTime.now();
    final tzDateTime = tz.TZDateTime.from(now, location);
    final offset = tzDateTime.timeZoneOffset;

    final hours = offset.inHours;
    final minutes = offset.inMinutes.remainder(60).abs();

    if (minutes == 0) {
      return 'UTC${hours >= 0 ? '+' : ''}$hours';
    } else {
      return 'UTC${hours >= 0 ? '+' : ''}$hours:${minutes.toString().padLeft(2, '0')}';
    }
  }

  static int getDayDifference(DateTime from, DateTime to) {
    final fromDate = DateTime(from.year, from.month, from.day);
    final toDate = DateTime(to.year, to.month, to.day);
    return toDate.difference(fromDate).inDays;
  }

  static String getDayDifferenceLabel(int difference) {
    if (difference == 0) return 'Same day';
    if (difference == 1) return '+1 day';
    if (difference == -1) return '-1 day';
    if (difference > 1) return '+$difference days';
    return '$difference days';
  }

  static List<Map<String, String>> getOverlapWindows({
    required String myTimezone,
    required String clientTimezone,
    required String myStartTime,
    required String myEndTime,
    required String clientStartTime,
    required String clientEndTime,
  }) {
    final now = DateTime.now();
    final myLocation = tz.getLocation(myTimezone);
    final clientLocation = tz.getLocation(clientTimezone);

    // Parse times
    final myStart = _parseTime(myStartTime);
    final myEnd = _parseTime(myEndTime);
    final clientStart = _parseTime(clientStartTime);
    final clientEnd = _parseTime(clientEndTime);

    // Create TZDateTime for today's work hours
    final myStartDT = tz.TZDateTime(
      myLocation,
      now.year,
      now.month,
      now.day,
      myStart.hour,
      myStart.minute,
    );
    final myEndDT = tz.TZDateTime(
      myLocation,
      now.year,
      now.month,
      now.day,
      myEnd.hour,
      myEnd.minute,
    );

    // Convert my hours to client timezone
    final myStartInClientTz = tz.TZDateTime.from(myStartDT, clientLocation);
    final myEndInClientTz = tz.TZDateTime.from(myEndDT, clientLocation);

    // Client's hours in their timezone
    final clientStartDT = tz.TZDateTime(
      clientLocation,
      myStartInClientTz.year,
      myStartInClientTz.month,
      myStartInClientTz.day,
      clientStart.hour,
      clientStart.minute,
    );
    final clientEndDT = tz.TZDateTime(
      clientLocation,
      myEndInClientTz.year,
      myEndInClientTz.month,
      myEndInClientTz.day,
      clientEnd.hour,
      clientEnd.minute,
    );

    // Find overlap
    final overlapStart = myStartInClientTz.isAfter(clientStartDT)
        ? myStartInClientTz
        : clientStartDT;
    final overlapEnd =
        myEndInClientTz.isBefore(clientEndDT) ? myEndInClientTz : clientEndDT;

    if (overlapEnd.isBefore(overlapStart) ||
        overlapEnd.isAtSameMomentAs(overlapStart)) {
      return [];
    }

    // Convert back to my timezone
    final overlapStartInMyTz = tz.TZDateTime.from(overlapStart, myLocation);
    final overlapEndInMyTz = tz.TZDateTime.from(overlapEnd, myLocation);

    return [
      {
        'myStart': _formatTime(overlapStartInMyTz),
        'myEnd': _formatTime(overlapEndInMyTz),
        'clientStart': _formatTime(overlapStart),
        'clientEnd': _formatTime(overlapEnd),
      }
    ];
  }

  static DateTime _parseTime(String time) {
    final parts = time.split(':');
    return DateTime(0, 1, 1, int.parse(parts[0]), int.parse(parts[1]));
  }

  static String _formatTime(tz.TZDateTime dt) {
    return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}
