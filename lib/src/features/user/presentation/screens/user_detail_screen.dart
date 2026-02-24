import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/app/routes/app_routes.dart';
import 'package:flutter_assignment/src/core/theme/app_colors.dart';
import 'package:flutter_assignment/src/core/utils/app_responsive.dart';
import 'package:flutter_assignment/src/features/user/domain/entities/app_user.dart';
import 'package:get/get.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppResponsive rs = AppResponsive(context);
    final Object? arg = Get.arguments;
    if (arg is! AppUser) {
      return const Scaffold(
        body: Center(child: Text('Invalid user data.')),
      );
    }

    final AppUser user = arg;
    return Scaffold(
      backgroundColor: AppColors.surfaceBackground,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () {
            if (Get.key.currentState?.canPop() ?? false) {
              Get.back();
            } else {
              Get.offNamed(AppRoutes.users);
            }
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded, size: rs.r(18)),
        ),
        titleSpacing: 0,
        title: Text(
          'User Details',
          style: TextStyle(fontSize: rs.sp(28), fontWeight: FontWeight.w600),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.only(top: rs.h(16), bottom: rs.h(18)),
        children: <Widget>[
          Center(
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                CircleAvatar(
                  radius: rs.r(44),
                  backgroundColor: const Color(0xFFE7E6EB),
                  backgroundImage: NetworkImage(user.image),
                ),
                Positioned(
                  right: -1,
                  bottom: -1,
                  child: Container(
                    height: rs.r(16),
                    width: rs.r(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF22C685),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: rs.r(2)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: rs.h(16)),
          Text(
            user.fullName,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: rs.sp(40),
              fontWeight: FontWeight.w700,
              color: Color(0xFF22242C),
            ),
          ),
          SizedBox(height: rs.h(4)),
          Text(
            user.companyName,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: rs.sp(16),
              color: Color(0xFFA3A2AC),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: rs.h(20)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: rs.w(16)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                _ActionItem(
                  icon: Icons.call_outlined,
                  label: 'Call',
                  selected: true,
                  onTap: () {},
                ),
                _ActionItem(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: 'Message',
                  onTap: () {},
                ),
                _ActionItem(
                  icon: Icons.videocam_outlined,
                  label: 'Video',
                  onTap: () {},
                ),
                _ActionItem(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  onTap: () {},
                ),
              ],
            ),
          ),
          SizedBox(height: rs.h(16)),
          const Divider(height: 1, color: Color(0xFFE5E4EA)),
          SizedBox(height: rs.h(16)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: rs.w(16)),
            child: Text(
              'Contact Information',
              style: TextStyle(
                fontSize: rs.sp(22),
                fontWeight: FontWeight.w600,
                color: const Color(0xFF23242A),
              ),
            ),
          ),
          SizedBox(height: rs.h(12)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: rs.w(16)),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(rs.r(12)),
                border: Border.all(color: const Color(0xFFE8E7ED)),
              ),
              child: Column(
                children: <Widget>[
                  _ContactRow(
                    icon: Icons.call_outlined,
                    title: 'Mobile Phone',
                    value: user.phone,
                  ),
                  const Divider(height: 1, color: Color(0xFFE8E7ED)),
                  _ContactRow(
                    icon: Icons.email_outlined,
                    title: 'Email Address',
                    value: user.email,
                  ),
                  const Divider(height: 1, color: Color(0xFFE8E7ED)),
                  _ContactRow(
                    icon: Icons.location_on_outlined,
                    title: 'Office Location',
                    value: user.officeLocation,
                    isLast: true,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionItem extends StatelessWidget {
  const _ActionItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final AppResponsive rs = AppResponsive(context);
    final Color bg = selected ? AppColors.primary : const Color(0xFFEDECf3);
    final Color iconColor = selected ? Colors.white : const Color(0xFF5E5D6C);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(rs.r(28)),
      child: Column(
        children: <Widget>[
          Container(
            height: rs.r(44),
            width: rs.r(44),
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: rs.r(20)),
          ),
          SizedBox(height: rs.h(8)),
          Text(
            label,
            style: TextStyle(
              fontSize: rs.sp(14),
              color: Color(0xFF333641),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.title,
    required this.value,
    this.isLast = false,
  });

  final IconData icon;
  final String title;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final AppResponsive rs = AppResponsive(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(rs.w(12), rs.h(12), rs.w(12), isLast ? rs.h(14) : rs.h(12)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            height: rs.r(34),
            width: rs.r(34),
            decoration: const BoxDecoration(
              color: Color(0xFFF0EFF4),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: rs.r(18), color: const Color(0xFF696877)),
          ),
          SizedBox(width: rs.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: TextStyle(
                    fontSize: rs.sp(13),
                    color: Color(0xFFA3A2AC),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: rs.h(2)),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: rs.sp(18),
                    color: Color(0xFF22242C),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
