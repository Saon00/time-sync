import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/colors.dart';
import 'package:timesync/app/constants/strings.dart';
import 'package:timesync/app/routes/app_routes.dart';
import 'package:timesync/core/models/client_model.dart';
import 'package:timesync/core/services/tz_service.dart';
import 'package:timesync/core/utils/datetime_formatters.dart';
import 'package:timesync/core/utils/responsive.dart';
import 'package:timesync/core/widgets/neumorphic_container.dart';
import 'package:timesync/features/clients/data/clients_repository.dart';
import 'package:timesync/features/meetings/controller/meetings_controller.dart';
import 'package:timesync/features/meetings/ui/widgets/meeting_tile.dart';

class ClientDetailPage extends StatelessWidget {
  const ClientDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final client = Get.arguments as ClientModel;
    final meetingsController = Get.find<MeetingsController>();
    final meetings = meetingsController.getMeetingsByClientId(client.id);
    final padding = Responsive.getPagePadding(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(client.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_rounded),
            onPressed: () => Get.toNamed(AppRoutes.clientForm, arguments: client),
          ),
          IconButton(
            icon: const Icon(Icons.delete_rounded),
            onPressed: () => _confirmDelete(context, client),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NeumorphicContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InfoRow(label: 'Name', value: client.name),
                  if (client.company != null) ...[
                    const SizedBox(height: 12),
                    _InfoRow(label: 'Company', value: client.company!),
                  ],
                  if (client.email != null) ...[
                    const SizedBox(height: 12),
                    _InfoRow(label: 'Email', value: client.email!),
                  ],
                  const SizedBox(height: 12),
                  _InfoRow(
                    label: 'Timezone',
                    value: '${client.timezone} (${TzService.getUtcOffset(client.timezone)})',
                  ),
                  if (client.notes != null) ...[
                    const SizedBox(height: 12),
                    _InfoRow(label: 'Notes', value: client.notes!),
                  ],
                  const SizedBox(height: 12),
                  _InfoRow(
                    label: 'Created',
                    value: DateTimeFormatters.formatDateTime(client.createdAt),
                  ),
                  const SizedBox(height: 12),
                  _InfoRow(
                    label: 'Last Updated',
                    value: DateTimeFormatters.timeAgo(client.updatedAt),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Upcoming Meetings',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                TextButton.icon(
                  onPressed: () => Get.toNamed(
                    AppRoutes.meetingForm,
                    arguments: {'clientId': client.id},
                  ),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (meetings.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    'No upcoming meetings',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: meetings.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return MeetingTile(meeting: meetings[index]);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, ClientModel client) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Client'),
        content: Text('Are you sure you want to delete ${client.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final repo = ClientsRepository();
              await repo.deleteClient(client.id);
              Navigator.pop(context);
              Get.back();
              Get.snackbar('Success', 'Client deleted');
            },
            child: const Text('Delete', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }
}
