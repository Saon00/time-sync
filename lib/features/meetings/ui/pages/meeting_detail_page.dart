import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/colors.dart';
import 'package:timesync/app/routes/app_routes.dart';
import 'package:timesync/core/models/meeting_model.dart';
import 'package:timesync/core/utils/datetime_formatters.dart';
import 'package:timesync/core/utils/responsive.dart';
import 'package:timesync/core/widgets/neumorphic_container.dart';
import 'package:timesync/features/clients/data/clients_repository.dart';
import 'package:timesync/features/meetings/data/meetings_repository.dart';

import '../widgets/meeting_time_dual_view.dart';

class MeetingDetailPage extends StatelessWidget {
  const MeetingDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final meeting = Get.arguments as MeetingModel;
    final clientsRepo = ClientsRepository();
    final client = clientsRepo.getClient(meeting.clientId);
    final padding = Responsive.getPagePadding(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meeting Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_rounded),
            onPressed: () => Get.toNamed(AppRoutes.meetingForm, arguments: meeting),
          ),
          IconButton(
            icon: const Icon(Icons.delete_rounded),
            onPressed: () => _confirmDelete(context, meeting),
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
                  Text(meeting.title, style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 16),
                  _InfoRow(label: 'Client', value: client?.name ?? 'Unknown'),
                  const SizedBox(height: 12),
                  _InfoRow(label: 'Type', value: meeting.meetingType),
                  const SizedBox(height: 12),
                  _InfoRow(
                    label: 'Duration',
                    value: DateTimeFormatters.formatDuration(meeting.durationMinutes),
                  ),
                  if (meeting.locationOrLink != null) ...[
                    const SizedBox(height: 12),
                    _InfoRow(label: 'Location/Link', value: meeting.locationOrLink!),
                    TextButton.icon(
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: meeting.locationOrLink!));
                        Get.snackbar('Copied', 'Link copied to clipboard');
                      },
                      icon: const Icon(Icons.copy_rounded, size: 16),
                      label: const Text('Copy Link'),
                    ),
                  ],
                  if (meeting.notes != null) ...[
                    const SizedBox(height: 12),
                    _InfoRow(label: 'Notes', value: meeting.notes!),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (client != null)
              MeetingTimeDualView(
                meeting: meeting,
                client: client,
              ),
          ],
        ),
      ),
    );
  }

  static void _confirmDelete(BuildContext context, MeetingModel meeting) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Meeting'),
        content: Text('Are you sure you want to delete "${meeting.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final repo = MeetingsRepository();
              await repo.deleteMeeting(meeting.id);
              Navigator.pop(context);
              Get.back();
              Get.snackbar('Success', 'Meeting deleted');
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

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 4),
        Text(value, style: Theme.of(context).textTheme.bodyLarge),
      ],
    );
  }
}
