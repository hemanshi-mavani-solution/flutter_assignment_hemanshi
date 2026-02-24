import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/app/routes/app_routes.dart';
import 'package:flutter_assignment/src/core/theme/app_colors.dart';
import 'package:flutter_assignment/src/core/utils/app_responsive.dart';
import 'package:flutter_assignment/src/features/cart/presentation/providers/cart_provider.dart';
import 'package:flutter_assignment/src/features/cart/presentation/screens/cart_screen.dart';
import 'package:flutter_assignment/src/features/product/presentation/screens/product_list_screen.dart';
import 'package:flutter_assignment/src/features/user/presentation/screens/user_list_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

enum MainTab {
  shop,
  cart,
  users,
}

class MainBottomNavigation extends ConsumerStatefulWidget {
  const MainBottomNavigation({super.key});

  @override
  ConsumerState<MainBottomNavigation> createState() => _MainBottomNavigationState();
}

class _MainBottomNavigationState extends ConsumerState<MainBottomNavigation> {
  late MainTab _currentTab;

  @override
  void initState() {
    super.initState();
    _currentTab = _tabFromRoute(Get.currentRoute);
  }

  MainTab _tabFromRoute(String route) {
    if (route == AppRoutes.cart) {
      return MainTab.cart;
    }
    if (route == AppRoutes.users) {
      return MainTab.users;
    }
    return MainTab.shop;
  }

  void _onTabTap(MainTab tab) {
    if (_currentTab == tab) {
      return;
    }
    setState(() => _currentTab = tab);
    if (tab == MainTab.shop) {
      Get.offNamed(AppRoutes.products);
      return;
    }
    if (tab == MainTab.cart) {
      Get.offNamed(AppRoutes.cart);
      return;
    }
    Get.offNamed(AppRoutes.users);
  }

  Widget getScreenView() {
    switch (_currentTab) {
      case MainTab.shop:
        return ProductListScreen();
      case MainTab.cart:
        return CartScreen();
      case MainTab.users:
        return UserListScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppResponsive rs = AppResponsive(context);
    final int cartCount = ref.watch(cartTotalItemsProvider);
    return Material(
      color: Colors.white,
      child: Scaffold(
        body: SafeArea(
          top: false,
          child: getScreenView(),
        ),
        bottomNavigationBar: Container(
          height: 66,
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0xFFEAEAF0))),
          ),
          padding: EdgeInsets.fromLTRB(rs.w(12), 8, rs.w(12), 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              _BottomNavItem(
                icon: Icons.local_mall_outlined,
                label: 'Shop',
                selected: _currentTab == MainTab.shop,
                onTap: () => _onTabTap(MainTab.shop),
              ),
              Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  _BottomNavItem(
                    icon: Icons.shopping_cart_outlined,
                    label: 'Cart',
                    selected: _currentTab == MainTab.cart,
                    onTap: () => _onTabTap(MainTab.cart),
                  ),
                  if (cartCount > 0)
                    Positioned(
                      right: -4,
                      top: -2,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(rs.r(10)),
                        ),
                        child: Text(
                          '$cartCount',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: rs.sp(10),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              _BottomNavItem(
                icon: Icons.person_outline_rounded,
                label: 'Users',
                selected: _currentTab == MainTab.users,
                onTap: () => _onTabTap(MainTab.users),
              ),
            ],
          ),
        ),
      ),

    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppResponsive rs = AppResponsive(context);
    final Color color = selected ? AppColors.primary : AppColors.tabInactive;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(rs.r(10)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: rs.w(8)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(icon, size: rs.r(20), color: color),
            SizedBox(height: rs.h(2)),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: rs.sp(12),
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
