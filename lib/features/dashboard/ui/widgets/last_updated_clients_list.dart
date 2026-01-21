import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/strings.dart';
import 'package:timesync/core/widgets/empty_state.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/models/client_model.dart';
import '../../../clients/ui/widgets/client_tile.dart';

class LastUpdatedClientsList extends StatelessWidget {
  final RxList<ClientModel> clients;

  const LastUpdatedClientsList({
    super.key,
    required this.clients,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (clients.isEmpty) {
        return EmptyState(
          icon: Icons.people_outline_rounded,
          title: AppStrings.noClients,
          description: AppStrings.noClientsDesc,
          action: ElevatedButton.icon(
            onPressed: () => Get.toNamed(AppRoutes.clientForm),
            icon: const Icon(Icons.add_rounded),
            label: const Text(AppStrings.addClient),
          ),
        );
      }

      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: clients.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return ClientTile(client: clients[index]);
        },
      );
    });
  }
}
