import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timesync/app/constants/colors.dart';
import 'package:timesync/core/services/tz_service.dart';
import 'package:timesync/core/utils/datetime_formatters.dart';
import 'package:timesync/core/widgets/neumorphic_container.dart';

class ResultCard extends StatelessWidget {
  final tz.TZDateTime convertedDateTime;
  final String fromOffset;
  final String toOffset;
  final int dayDifference;

  const ResultCard({
    super.key,
    required this.convertedDateTime,
    required this.fromOffset,
    required this.toOffset,
    required this.dayDifference,
  });

  @override
  Widget build(BuildContext context) {
    return NeumorphicContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Result', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateTimeFormatters.formatDateTimeFull(convertedDateTime),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(toOffset, style: Theme.of(context).textTheme.bodyMedium),
                if (dayDifference != 0) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.info.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      TzService.getDayDifferenceLabel(dayDifference),
                      style: const TextStyle(
                        color: AppColors.info,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
