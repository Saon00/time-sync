import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/colors.dart';
import 'package:timesync/app/constants/strings.dart';

import '../../../app/routes/app_routes.dart';
import '../../../features/clients/ui/pages/clients_page.dart';
import '../../../features/converter/ui/pages/converter_page.dart';
import '../../../features/dashboard/ui/pages/dashboard_page.dart';
import '../../controller/shell_controller.dart';

class ShellPage extends StatelessWidget {
  const ShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ShellController>();

    return Obx(() => Scaffold(
      body: IndexedStack(
        index: controller.currentIndex.value,
        children: const [
          DashboardPage(),
          ClientsPage(),
          ConverterPage(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowDark.withOpacity(0.1),
              offset: const Offset(0, -2),
              blurRadius: 8,
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home_rounded,
                  label: AppStrings.navHome,
                  isSelected: controller.currentIndex.value == 0,
                  onTap: () => controller.changePage(0),
                ),
                _NavItem(
                  icon: Icons.people_rounded,
                  label: AppStrings.navClients,
                  isSelected: controller.currentIndex.value == 1,
                  onTap: () => controller.changePage(1),
                ),
                _NavItem(
                  icon: Icons.public_rounded,
                  label: AppStrings.navConverter,
                  isSelected: controller.currentIndex.value == 2,
                  onTap: () => controller.changePage(2),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: _buildFAB(context),
    ));
  }

  Widget _buildFAB(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => _showAddMenu(context),
      child: const Icon(Icons.add_rounded),
    );
  }

  void _showAddMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.person_add_rounded, color: AppColors.primary),
                title: const Text(AppStrings.addClient),
                onTap: () {
                  Navigator.pop(context);
                  Get.toNamed(AppRoutes.clientForm);
                },
              ),
              ListTile(
                leading: const Icon(Icons.event_rounded, color: AppColors.primary),
                title: const Text(AppStrings.addMeeting),
                onTap: () {
                  Navigator.pop(context);
                  Get.toNamed(AppRoutes.meetingForm);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}