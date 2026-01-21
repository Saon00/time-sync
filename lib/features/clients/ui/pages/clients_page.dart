import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/strings.dart';
import 'package:timesync/core/utils/responsive.dart';
import 'package:timesync/core/widgets/empty_state.dart';

import '../../../../app/routes/app_routes.dart';
import '../../controller/clients_controller.dart';
import '../widgets/client_tile.dart';

class ClientsPage extends StatelessWidget {
  const ClientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ClientsController>();
    final padding = Responsive.getPagePadding(context);
    final maxWidth = Responsive.getMaxWidth(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.clients),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: controller.refresh,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => controller.refresh(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: padding,
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Column(
                children: [
                  TextField(
                    onChanged: controller.search,
                    decoration: InputDecoration(
                      hintText: AppStrings.search,
                      prefixIcon: const Icon(Icons.search_rounded),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Obx(() => _buildClientsList(controller)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildClientsList(ClientsController controller) {
    if (controller.clients.isEmpty) {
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
      itemCount: controller.clients.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return ClientTile(client: controller.clients[index]);
      },
    );
  }
}