import 'package:flutter/material.dart';
import 'package:timesync/core/utils/datetime_formatters.dart';
import 'package:timesync/core/widgets/neumorphic_button.dart';
import 'package:timesync/core/widgets/neumorphic_container.dart';

class BaseTimeCard extends StatelessWidget {
  final DateTime dateTime;
  final Function(DateTime) onDateTimeChanged;
  final VoidCallback onNowPressed;

  const BaseTimeCard({
    super.key,
    required this.dateTime,
    required this.onDateTimeChanged,
    required this.onNowPressed,
  });

  Future<void> _pickDateTime(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: dateTime,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    
    if (date == null) return;
    
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(dateTime),
    );
    
    if (time == null) return;
    
    onDateTimeChanged(DateTime(date.year, date.month, date.day, time.hour, time.minute));
  }

  @override
  Widget build(BuildContext context) {
    return NeumorphicContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Base Time', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => _pickDateTime(context),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateTimeFormatters.formatDate(dateTime),
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          DateTimeFormatters.formatTime(dateTime),
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              NeumorphicButton(
                onPressed: onNowPressed,
                padding: const EdgeInsets.all(16),
                child: const Icon(Icons.update_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
