import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/core/theme/app_colors.dart';
import 'package:flutter_assignment/src/core/utils/app_responsive.dart';
import 'package:flutter_assignment/src/core/providers/network_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NetworkStatusOverlay extends ConsumerWidget {
  const NetworkStatusOverlay({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppResponsive rs = AppResponsive(context);
    final AsyncValue<bool> status = ref.watch(networkStatusProvider);
    final bool isOffline = status.maybeWhen(
      data: (bool connected) => !connected,
      orElse: () => false,
    );

    return Material(
      child: Stack(
        children: <Widget>[
          child,
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: isOffline
                ? ColoredBox(
                    key: const ValueKey<String>('offline_screen'),
                    color: const Color(0xFFF3F2F7),
                    child: SafeArea(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: rs.w(32)),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Container(
                                height: rs.r(120),
                                width: rs.r(120),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFEDECF1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.wifi_off_rounded,
                                  size: rs.r(56),
                                  color: const Color(0xFF8B8797),
                                ),
                              ),
                              SizedBox(height: rs.h(28)),
                              Text(
                                "You're Offline",
                                style: TextStyle(
                                  fontSize: rs.sp(38),
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF1F1F28),
                                  decoration: TextDecoration.none,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: rs.h(16)),
                              Text(
                                'Please check your internet connection\nand try again to browse products.',
                                style: TextStyle(
                                  fontSize: rs.sp(16),
                                  color: const Color(0xFF8B8797),
                                  height: 1.4,
                                  decoration: TextDecoration.none,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: rs.h(40)),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: () =>
                                      ref.read(networkStatusServiceProvider).refresh(),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: Colors.white,
                                    minimumSize: Size.fromHeight(rs.h(56)),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(rs.r(14)),
                                    ),
                                    textStyle: TextStyle(
                                      fontSize: rs.sp(24),
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                  icon: Icon(Icons.refresh_rounded, size: rs.r(20)),
                                  label: const Text('Try Again'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
