import 'package:get/get.dart';

import '../../../core/models/client_model.dart';
import '../../../core/models/meeting_model.dart';
import '../../clients/data/clients_repository.dart';
import '../../meetings/data/meetings_repository.dart';


class DashboardController extends GetxController {
  final _clientsRepo = ClientsRepository();
  final _meetingsRepo = MeetingsRepository();

  final RxList<MeetingModel> upcomingMeetings = <MeetingModel>[].obs;
  final RxList<ClientModel> recentClients = <ClientModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() {
    isLoading.value = true;
    
    upcomingMeetings.value = _meetingsRepo.getUpcomingMeetings();
    
    final clients = _clientsRepo.getClientsSortedByUpdated();
    recentClients.value = clients.take(5).toList();
    
    isLoading.value = false;
  }

  void refresh() {
    loadData();
  }
}
