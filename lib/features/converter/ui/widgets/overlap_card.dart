import 'package:flutter/material.dart';
import 'package:timesync/app/constants/colors.dart';
import 'package:timesync/core/widgets/neumorphic_container.dart';

class OverlapCard extends StatelessWidget {
  final String myTimezone;
  final String clientTimezone;
  final Map<String, String> myWorkingHours;
  final Map<String, String> clientWorkingHours;
  final Function(TimeOfDay, TimeOfDay) onUpdateMyHours;
  final Function(TimeOfDay, TimeOfDay) onUpdateClientHours;
  final List<Map<String, String>> overlapWindows;

  const OverlapCard({
    super.key,
    required this.myTimezone,
    required this.clientTimezone,
    required this.myWorkingHours,
    required this.clientWorkingHours,
    required this.onUpdateMyHours,
    required this.onUpdateClientHours,
    required this.overlapWindows,
  });

  @override
  Widget build(BuildContext context) {
    return NeumorphicContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Meeting Overlap Window', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Text('Working Hours', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text('My Hours: ${myWorkingHours['start']} - ${myWorkingHours['end']}'),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text('Client Hours: ${clientWorkingHours['start']} - ${clientWorkingHours['end']}'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (overlapWindows.isEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.warning.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('No overlap in working hours'),
            )
          else
            ...overlapWindows.map((window) => Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Your Time: ${window['myStart']} - ${window['myEnd']}'),
                  const SizedBox(height: 4),
                  Text('Client Time: ${window['clientStart']} - ${window['clientEnd']}'),
                ],
              ),
            )),
        ],
      ),
    );
  }
}
