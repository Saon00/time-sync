import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/colors.dart';
import 'package:timesync/core/services/tz_service.dart';
import 'package:timesync/core/widgets/neumorphic_chip.dart';
import 'package:timesync/core/widgets/neumorphic_container.dart';
import 'package:timesync/features/clients/ui/widgets/timezone_picker_sheet.dart';
import 'package:timesync/features/converter/controller/converter_controller.dart';

class TimezonePickerCard extends StatelessWidget {
  final String label;
  final String timezone;
  final Function(String) onTimezoneSelected;
  final List<String> favoriteTimezones;
  final List<String> recentTimezones;
  final Function(String) onToggleFavorite;

  const TimezonePickerCard({
    super.key,
    required this.label,
    required this.timezone,
    required this.onTimezoneSelected,
    required this.favoriteTimezones,
    required this.recentTimezones,
    required this.onToggleFavorite,
  });

  void _showTimezonePicker(BuildContext context) {
    final controller = Get.find<ConverterController>();
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => TimezonePickerSheet(
        timezones: controller.getTimezones(),
        initialTimezone: timezone,
        onSelect: onTimezoneSelected,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = favoriteTimezones.contains(timezone);

    return NeumorphicContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(label, style: Theme.of(context).textTheme.headlineSmall),
              ),
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: isFavorite ? Colors.amber : AppColors.textTertiary,
                ),
                onPressed: () => onToggleFavorite(timezone),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _showTimezonePicker(context),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(timezone, style: Theme.of(context).textTheme.bodyLarge),
                        Text(
                          TzService.getUtcOffset(timezone),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_drop_down_rounded),
                ],
              ),
            ),
          ),
          if (recentTimezones.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text('Recent', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: recentTimezones.map((tz) => NeumorphicChip(
                label: tz.split('/').last,
                isSelected: tz == timezone,
                onTap: () => onTimezoneSelected(tz),
              )).toList(),
            ),
          ],
        ],
      ),
    );
  }
}
