import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/colors.dart';
import 'package:timesync/core/services/tz_service.dart';
import 'package:timesync/core/utils/datetime_formatters.dart';
import 'package:timesync/core/widgets/neumorphic_container.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/models/client_model.dart';

class ClientTile extends StatelessWidget {
  final ClientModel client;

  const ClientTile({
    super.key,
    required this.client,
  });

  @override
  Widget build(BuildContext context) {
    return NeumorphicContainer(
      onTap: () => Get.toNamed(AppRoutes.clientDetail, arguments: client),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  client.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                if (client.company != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    client.company!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.public_rounded,
                      size: 16,
                      color: AppColors.textTertiary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${client.timezone} (${TzService.getUtcOffset(client.timezone)})',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Updated ${DateTimeFormatters.timeAgo(client.updatedAt)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.textTertiary,
          ),
        ],
      ),
    );
  }
}
