import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/strings.dart';
import 'package:timesync/core/utils/responsive.dart';

import '../../controller/converter_controller.dart';
import '../widgets/base_time_card.dart';
import '../widgets/overlap_card.dart';
import '../widgets/result_card.dart';
import '../widgets/timezone_picker_card.dart';

class ConverterPage extends StatelessWidget {
  const ConverterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ConverterController>();
    final padding = Responsive.getPagePadding(context);
    final maxWidth = Responsive.getMaxWidth(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.converter),
      ),
      body: SingleChildScrollView(
        padding: padding,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Column(
              children: [
                Obx(() => BaseTimeCard(
                  dateTime: controller.baseDateTime.value,
                  onDateTimeChanged: controller.setBaseDateTime,
                  onNowPressed: controller.setNow,
                )),
                const SizedBox(height: 16),
                Obx(() => TimezonePickerCard(
                  label: AppStrings.fromTimezone,
                  timezone: controller.fromTimezone.value,
                  onTimezoneSelected: controller.setFromTimezone,
                  favoriteTimezones: controller.favoriteTimezones,
                  recentTimezones: controller.recentTimezones,
                  onToggleFavorite: controller.toggleFavorite,
                )),
                const SizedBox(height: 8),
                Center(
                  child: IconButton(
                    icon: const Icon(Icons.swap_vert_rounded, size: 32),
                    onPressed: controller.swapTimezones,
                  ),
                ),
                const SizedBox(height: 8),
                Obx(() => TimezonePickerCard(
                  label: AppStrings.toTimezone,
                  timezone: controller.toTimezone.value,
                  onTimezoneSelected: controller.setToTimezone,
                  favoriteTimezones: controller.favoriteTimezones,
                  recentTimezones: controller.recentTimezones,
                  onToggleFavorite: controller.toggleFavorite,
                )),
                const SizedBox(height: 16),
                Obx(() => ResultCard(
                  convertedDateTime: controller.getConvertedDateTime(),
                  fromOffset: controller.getFromOffset(),
                  toOffset: controller.getToOffset(),
                  dayDifference: controller.getDayDifference(),
                )),
                const SizedBox(height: 16),
                Obx(() => OverlapCard(
                  myTimezone: controller.fromTimezone.value,
                  clientTimezone: controller.toTimezone.value,
                  myWorkingHours: controller.myWorkingHours,
                  clientWorkingHours: controller.clientWorkingHours,
                  onUpdateMyHours: controller.updateMyWorkingHours,
                  onUpdateClientHours: controller.updateClientWorkingHours,
                  overlapWindows: controller.getOverlapWindows(),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}