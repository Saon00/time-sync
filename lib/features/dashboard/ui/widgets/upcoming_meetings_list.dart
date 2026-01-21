import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/strings.dart';
import 'package:timesync/core/widgets/empty_state.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/models/meeting_model.dart';
import '../../../meetings/ui/widgets/meeting_tile.dart';

class UpcomingMeetingsList extends StatelessWidget {
  final RxList<MeetingModel> meetings;

  const UpcomingMeetingsList({
    super.key,
    required this.meetings,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (meetings.isEmpty) {
        return EmptyState(
          icon: Icons.event_busy_rounded,
          title: AppStrings.noMeetings,
          description: AppStrings.noMeetingsDesc,
          action: ElevatedButton.icon(
            onPressed: () => Get.toNamed(AppRoutes.meetingForm),
            icon: const Icon(Icons.add_rounded),
            label: const Text(AppStrings.addMeeting),
          ),
        );
      }

      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: meetings.length > 5 ? 5 : meetings.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return MeetingTile(meeting: meetings[index]);
        },
      );
    });
  }
}
