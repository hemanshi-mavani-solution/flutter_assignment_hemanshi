import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/app/routes/app_routes.dart';
import 'package:flutter_assignment/src/core/theme/app_colors.dart';
import 'package:flutter_assignment/src/core/utils/app_responsive.dart';
import 'package:flutter_assignment/src/core/widgets/app_shimmer.dart';
import 'package:flutter_assignment/src/features/user/domain/entities/app_user.dart';
import 'package:flutter_assignment/src/features/user/presentation/providers/user_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

class UserListScreen extends ConsumerWidget {
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppResponsive rs = AppResponsive(context);
    final AsyncValue<List<AppUser>> usersState = ref.watch(usersProvider);

    return Scaffold(
      backgroundColor: AppColors.surfaceBackground,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: rs.w(16),
        title: Text(
          'Users',
          style: TextStyle(fontSize: rs.sp(24), fontWeight: FontWeight.w700),
        ),
      ),
      body: usersState.when(
        data: (List<AppUser> users) {
          if (users.isEmpty) {
            return const Center(child: Text('No users found.'));
          }
          return RefreshIndicator(
            onRefresh: () async => ref.refresh(usersProvider.future),
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.only(top: rs.h(2), bottom: rs.h(10)),
              itemCount: users.length,
              separatorBuilder: (BuildContext context, int index) =>
                  const Divider(height: 1, color: Color(0xFFE6E5EA)),
              itemBuilder: (BuildContext context, int index) {
                final AppUser user = users[index];
                return InkWell(
                  splashColor: const Color(0x11000000),
                  highlightColor: Colors.transparent,
                  onTap: () =>
                      Get.toNamed(AppRoutes.userDetail, arguments: user),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: rs.w(16),
                      vertical: rs.h(10),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        CircleAvatar(
                          radius: rs.r(22),
                          backgroundImage: NetworkImage(user.image),
                          backgroundColor: const Color(0xFFE9E8EE),
                        ),
                        SizedBox(width: rs.w(12)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                user.fullName,
                                style: TextStyle(
                                  fontSize: rs.sp(17),
                                  color: Color(0xFF1F1F28),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: rs.h(4)),
                              Text(
                                user.email,
                                style: TextStyle(
                                  fontSize: rs.sp(14),
                                  color: Color(0xFFA2A0AB),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: rs.h(2)),
                              Text(
                                user.companyName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: rs.sp(14),
                                  color: Color(0xFF8A8894),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: rs.h(4)),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.call,
                                    size: rs.h(12),
                                    color: Colors.grey,
                                  ),
                                  SizedBox(width: rs.h(3)),
                                  Text(
                                    user.phone,
                                    style: TextStyle(
                                      fontSize: rs.sp(13),
                                      color: Color(0xFFC4C2CD),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
        error: (Object error, StackTrace stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  'Failed to load users.\n$error',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => ref.refresh(usersProvider),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
        loading: () => const UserListShimmer(),
      ),
    );
  }
}
