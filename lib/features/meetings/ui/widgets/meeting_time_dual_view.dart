import 'package:flutter/material.dart';
import 'package:timesync/core/models/client_model.dart';
import 'package:timesync/core/models/meeting_model.dart';
import 'package:timesync/core/services/tz_service.dart';
import 'package:timesync/core/utils/datetime_formatters.dart';
import 'package:timesync/core/widgets/neumorphic_container.dart';

class MeetingTimeDualView extends StatelessWidget {
  final MeetingModel meeting;
  final ClientModel client;

  const MeetingTimeDualView({
    super.key,
    required this.meeting,
    required this.client,
  });

  @override
  Widget build(BuildContext context) {
    final clientTime = TzService.convertToTimezone(meeting.startDateTime, client.timezone);

    return NeumorphicContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Meeting Time', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          _TimeView(
            label: 'Your Time',
            dateTime: meeting.startDateTime,
            timezone: 'Local',
          ),
          const SizedBox(height: 16),
          _TimeView(
            label: 'Client Time',
            dateTime: clientTime,
            timezone: '${client.timezone} (${TzService.getUtcOffset(client.timezone)})',
          ),
        ],
      ),
    );
  }
}

class _TimeView extends StatelessWidget {
  final String label;
  final DateTime dateTime;
  final String timezone;

  const _TimeView({
    required this.label,
    required this.dateTime,
    required this.timezone,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 4),
        Text(
          DateTimeFormatters.formatDateTimeFull(dateTime),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        Text(timezone, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
