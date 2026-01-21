import 'package:get/get.dart';

import '../../../core/models/client_model.dart';
import '../../../core/services/id_service.dart';
import '../../../core/services/storage_service.dart';

class ClientsRepository {
  final _storage = Get.find<StorageService>();

  Future<void> createClient({
    required String name,
    String? company,
    String? email,
    required String timezone,
    String? notes,
  }) async {
    final now = DateTime.now();
    final client = ClientModel(
      id: IdService.generate(),
      name: name,
      company: company,
      email: email,
      timezone: timezone,
      notes: notes,
      createdAt: now,
      updatedAt: now,
    );

    await _storage.saveClient(client);
  }

  Future<void> updateClient({
    required String id,
    required String name,
    String? company,
    String? email,
    required String timezone,
    String? notes,
  }) async {
    final existing = _storage.getClient(id);
    if (existing == null) return;

    final updated = existing.copyWith(
      name: name,
      company: company,
      email: email,
      timezone: timezone,
      notes: notes,
      updatedAt: DateTime.now(),
    );

    await _storage.saveClient(updated);
  }

  Future<void> touchClient(String id) async {
    final client = _storage.getClient(id);
    if (client == null) return;

    final updated = client.copyWith(updatedAt: DateTime.now());
    await _storage.saveClient(updated);
  }

  Future<void> deleteClient(String id) async {
    await _storage.deleteClient(id);
  }

  ClientModel? getClient(String id) {
    return _storage.getClient(id);
  }

  List<ClientModel> getAllClients() {
    return _storage.getAllClients();
  }

  List<ClientModel> getClientsSortedByUpdated() {
    final clients = getAllClients();
    clients.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return clients;
  }

  List<ClientModel> searchClients(String query) {
    if (query.isEmpty) {
      return getClientsSortedByUpdated();
    }

    final lowerQuery = query.toLowerCase();
    return getAllClients().where((client) {
      return client.name.toLowerCase().contains(lowerQuery) ||
          (client.company?.toLowerCase().contains(lowerQuery) ?? false) ||
          (client.email?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }
}
