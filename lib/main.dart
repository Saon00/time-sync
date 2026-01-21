import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:timezone/data/latest.dart' as tz;

import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'app/theme/app_theme.dart';
import 'core/models/client_model.dart';
import 'core/models/meeting_model.dart';
import 'core/services/storage_service.dart';
import 'core/services/tz_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize timezone
  tz.initializeTimeZones();
  TzService.initialize();

  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(ClientModelAdapter());
  Hive.registerAdapter(MeetingModelAdapter());

  // Initialize storage service
  await Get.putAsync(() => StorageService().init());

  runApp(const TimeSyncApp());
}

class TimeSyncApp extends StatelessWidget {
  const TimeSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'TimeSync',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.shell,
      getPages: AppPages.pages,
    );
  }
}
