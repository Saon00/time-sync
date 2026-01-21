import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/colors.dart';
import 'package:timesync/app/routes/app_routes.dart';
import 'package:timesync/core/models/meeting_model.dart';
import 'package:timesync/core/utils/datetime_formatters.dart';
import 'package:timesync/core/widgets/neumorphic_container.dart';
import 'package:timesync/features/clients/data/clients_repository.dart';

class MeetingTile extends StatelessWidget {
  final MeetingModel meeting;

  const MeetingTile({
    super.key,
    required this.meeting,
  });

  @override
  Widget build(BuildContext context) {
    final clientsRepo = ClientsRepository();
    final client = clientsRepo.getClient(meeting.clientId);

    return NeumorphicContainer(
      onTap: () => Get.toNamed(AppRoutes.meetingDetail, arguments: meeting),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  meeting.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              _MeetingTypeBadge(type: meeting.meetingType),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.person_rounded, size: 16, color: AppColors.textTertiary),
              const SizedBox(width: 4),
              Text(
                client?.name ?? 'Unknown',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.schedule_rounded, size: 16, color: AppColors.textTertiary),
              const SizedBox(width: 4),
              Text(
                '${DateTimeFormatters.getRelativeDay(meeting.startDateTime)} • ${DateTimeFormatters.formatTime(meeting.startDateTime)}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.timer_rounded, size: 16, color: AppColors.textTertiary),
              const SizedBox(width: 4),
              Text(
                DateTimeFormatters.formatDuration(meeting.durationMinutes),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MeetingTypeBadge extends StatelessWidget {
  final String type;

  const _MeetingTypeBadge({required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getColor().withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        type,
        style: TextStyle(
          color: _getColor(),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Color _getColor() {
    switch (type.toLowerCase()) {
      case 'call':
        return AppColors.info;
      case 'zoom':
        return AppColors.primary;
      case 'on-site':
      case 'onsite':
        return AppColors.success;
      default:
        return AppColors.textSecondary;
    }
  }
}
