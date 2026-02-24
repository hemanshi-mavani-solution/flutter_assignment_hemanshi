import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_assignment/src/app/routes/app_pages.dart';
import 'package:flutter_assignment/src/app/routes/app_routes.dart';
import 'package:flutter_assignment/src/core/theme/app_colors.dart';
import 'package:flutter_assignment/src/core/widgets/network_status_overlay.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Assignment',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
        ),
        fontFamily: GoogleFonts.inter().fontFamily,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.surfaceBackground,
          foregroundColor: AppColors.primary,
        ),
      ),
      initialRoute: AppRoutes.init,
      getPages: AppPages.pages,
      builder: (BuildContext context, Widget? child) {
        if (child == null) {
          return const SizedBox.shrink();
        }
        return NetworkStatusOverlay(child: child);
      },
    );
  }
}
