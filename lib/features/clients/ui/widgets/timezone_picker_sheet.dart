import 'package:flutter/material.dart';
import 'package:timesync/app/constants/colors.dart';
import 'package:timesync/core/services/tz_service.dart';

class TimezonePickerSheet extends StatefulWidget {
  final List<Map<String, String>> timezones;
  final String? initialTimezone;
  final Function(String) onSelect;

  const TimezonePickerSheet({
    super.key,
    required this.timezones,
    this.initialTimezone,
    required this.onSelect,
  });

  @override
  State<TimezonePickerSheet> createState() => _TimezonePickerSheetState();
}

class _TimezonePickerSheetState extends State<TimezonePickerSheet> {
  late List<Map<String, String>> filteredTimezones;
  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredTimezones = widget.timezones;
  }

  void _search(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredTimezones = widget.timezones;
      } else {
        final lowerQuery = query.toLowerCase();
        filteredTimezones = widget.timezones.where((tz) {
          final name = tz['name']!.toLowerCase();
          final zone = tz['zone']!.toLowerCase();
          return name.contains(lowerQuery) || zone.contains(lowerQuery);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.divider,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              onChanged: _search,
              decoration: InputDecoration(
                hintText: 'Search timezones',
                prefixIcon: const Icon(Icons.search_rounded),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredTimezones.length,
              itemBuilder: (context, index) {
                final tz = filteredTimezones[index];
                final zone = tz['zone']!;
                final name = tz['name']!;
                final offset = TzService.getUtcOffset(zone);
                final isSelected = zone == widget.initialTimezone;

                return ListTile(
                  title: Text(name),
                  subtitle: Text('$zone ($offset)'),
                  trailing: isSelected
                      ? const Icon(Icons.check_rounded, color: AppColors.primary)
                      : null,
                  selected: isSelected,
                  onTap: () {
                    widget.onSelect(zone);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
