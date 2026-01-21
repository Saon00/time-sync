import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/models/meeting_model.dart';
import '../../../core/services/storage_service.dart';
import '../data/meetings_repository.dart';

class MeetingsController extends GetxController {
  final _repository = MeetingsRepository();
  final _storage = Get.find<StorageService>();

  final RxList<MeetingModel> upcomingMeetings = <MeetingModel>[].obs;
  final RxBool isLoading = false.obs;

  Box<MeetingModel>? _meetingsBox;

  @override
  void onInit() {
    super.onInit();
    _meetingsBox = _storage.meetingsBox;
    loadMeetings();
    
    // Listen to box changes
    _meetingsBox?.listenable().addListener(_onBoxChange);
  }

  @override
  void onClose() {
    _meetingsBox?.listenable().removeListener(_onBoxChange);
    super.onClose();
  }

  void _onBoxChange() {
    loadMeetings();
  }

  void loadMeetings() {
    isLoading.value = true;
    upcomingMeetings.value = _repository.getUpcomingMeetings();
    isLoading.value = false;
  }

  List<MeetingModel> getMeetingsByClientId(String clientId) {
    return _repository.getUpcomingMeetingsByClientId(clientId);
  }

  Future<void> deleteMeeting(String id) async {
    await _repository.deleteMeeting(id);
    loadMeetings();
  }

  void refresh() {
    loadMeetings();
  }
}
