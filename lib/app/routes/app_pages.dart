import 'package:get/get.dart';

import '../../features/clients/controller/clients_controller.dart';
import '../../features/clients/ui/pages/client_detail_page.dart';
import '../../features/clients/ui/pages/client_form_page.dart';
import '../../features/converter/controller/converter_controller.dart';
import '../../features/dashboard/controller/dashboard_controller.dart';
import '../../features/meetings/controller/meetings_controller.dart';
import '../../features/meetings/ui/pages/meeting_detail_page.dart';
import '../../features/meetings/ui/pages/meeting_form_page.dart';
import '../../shell/controller/shell_controller.dart';
import '../../shell/ui/pages/shell_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.shell,
      page: () => const ShellPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ShellController());
        Get.lazyPut(() => DashboardController());
        Get.lazyPut(() => ClientsController());
        Get.lazyPut(() => MeetingsController());
        Get.lazyPut(() => ConverterController());
      }),
    ),
    GetPage(
      name: AppRoutes.clientDetail,
      page: () => const ClientDetailPage(),
    ),
    GetPage(
      name: AppRoutes.clientForm,
      page: () => const ClientFormPage(),
    ),
    GetPage(
      name: AppRoutes.meetingForm,
      page: () => const MeetingFormPage(),
    ),
    GetPage(
      name: AppRoutes.meetingDetail,
      page: () => const MeetingDetailPage(),
    ),
  ];
}
