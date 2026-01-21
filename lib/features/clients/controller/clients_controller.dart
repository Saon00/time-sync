import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/models/client_model.dart';
import '../../../core/services/storage_service.dart';
import '../data/clients_repository.dart';

class ClientsController extends GetxController {
  final _repository = ClientsRepository();
  final _storage = Get.find<StorageService>();

  final RxList<ClientModel> clients = <ClientModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxBool isLoading = false.obs;

  Box<ClientModel>? _clientsBox;

  @override
  void onInit() {
    super.onInit();
    _clientsBox = _storage.clientsBox;
    loadClients();
    
    // Listen to box changes
    _clientsBox?.listenable().addListener(_onBoxChange);
  }

  @override
  void onClose() {
    _clientsBox?.listenable().removeListener(_onBoxChange);
    super.onClose();
  }

  void _onBoxChange() {
    loadClients();
  }

  void loadClients() {
    isLoading.value = true;
    clients.value = _repository.searchClients(searchQuery.value);
    isLoading.value = false;
  }

  void search(String query) {
    searchQuery.value = query;
    loadClients();
  }

  Future<void> deleteClient(String id) async {
    await _repository.deleteClient(id);
    loadClients();
  }

  void refresh() {
    loadClients();
  }
}
