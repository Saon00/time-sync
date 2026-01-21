import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/strings.dart';
import 'package:timesync/core/utils/responsive.dart';

import '../../controller/dashboard_controller.dart';
import '../widgets/last_updated_clients_list.dart';
import '../widgets/upcoming_meetings_list.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();
    final padding = Responsive.getPagePadding(context);
    final maxWidth = Responsive.getMaxWidth(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.navHome),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.upcomingMeetings,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 16),
                  UpcomingMeetingsList(
                    meetings: controller.upcomingMeetings,
                  ),
                  const SizedBox(height: 32),
                  Text(
                    AppStrings.lastUpdatedClients,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 16),
                  LastUpdatedClientsList(
                    clients: controller.recentClients,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
