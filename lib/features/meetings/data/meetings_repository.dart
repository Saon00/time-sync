import 'package:get/get.dart';

import '../../../core/models/meeting_model.dart';
import '../../../core/services/id_service.dart';
import '../../../core/services/storage_service.dart';
import '../../clients/data/clients_repository.dart';

class MeetingsRepository {
  final _storage = Get.find<StorageService>();
  final _clientsRepo = ClientsRepository();

  Future<void> createMeeting({
    required String clientId,
    required String title,
    required DateTime startDateTime,
    int durationMinutes = 30,
    required String meetingType,
    String? locationOrLink,
    String? notes,
  }) async {
    final now = DateTime.now();
    final meeting = MeetingModel(
      id: IdService.generate(),
      clientId: clientId,
      title: title,
      startDateTime: startDateTime,
      durationMinutes: durationMinutes,
      meetingType: meetingType,
      locationOrLink: locationOrLink,
      notes: notes,
      createdAt: now,
      updatedAt: now,
    );

    await _storage.saveMeeting(meeting);
    await _clientsRepo.touchClient(clientId);
  }

  Future<void> updateMeeting({
    required String id,
    required String clientId,
    required String title,
    required DateTime startDateTime,
    int durationMinutes = 30,
    required String meetingType,
    String? locationOrLink,
    String? notes,
  }) async {
    final existing = _storage.getMeeting(id);
    if (existing == null) return;

    final updated = existing.copyWith(
      clientId: clientId,
      title: title,
      startDateTime: startDateTime,
      durationMinutes: durationMinutes,
      meetingType: meetingType,
      locationOrLink: locationOrLink,
      notes: notes,
      updatedAt: DateTime.now(),
    );

    await _storage.saveMeeting(updated);
    await _clientsRepo.touchClient(clientId);
  }

  Future<void> deleteMeeting(String id) async {
    await _storage.deleteMeeting(id);
  }

  MeetingModel? getMeeting(String id) {
    return _storage.getMeeting(id);
  }

  List<MeetingModel> getAllMeetings() {
    return _storage.getAllMeetings();
  }

  List<MeetingModel> getMeetingsByClientId(String clientId) {
    return _storage.getMeetingsByClientId(clientId);
  }

  List<MeetingModel> getUpcomingMeetings({int daysAhead = 30}) {
    final now = DateTime.now();
    final cutoff = now.add(Duration(days: daysAhead));

    return getAllMeetings()
        .where((meeting) =>
            meeting.startDateTime.isAfter(now) &&
            meeting.startDateTime.isBefore(cutoff))
        .toList()
      ..sort((a, b) => a.startDateTime.compareTo(b.startDateTime));
  }

  List<MeetingModel> getUpcomingMeetingsByClientId(String clientId) {
    return getUpcomingMeetings()
        .where((meeting) => meeting.clientId == clientId)
        .toList();
  }
}
