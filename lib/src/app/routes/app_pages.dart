import 'package:flutter_assignment/src/app/routes/app_routes.dart';
import 'package:flutter_assignment/src/core/widgets/main_bottom_navigation.dart';
import 'package:flutter_assignment/src/features/product/presentation/screens/product_detail_screen.dart';
import 'package:flutter_assignment/src/features/user/presentation/screens/user_detail_screen.dart';
import 'package:get/get.dart';

class AppPages {
  static final pages = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: AppRoutes.init,
      page: () => const MainBottomNavigation(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.products,
      page: () => const MainBottomNavigation(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.productDetail,
      page: () => const ProductDetailScreen(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.cart,
      page: () => const MainBottomNavigation(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.users,
      page: () => const MainBottomNavigation(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.userDetail,
      page: () => const UserDetailScreen(),
    ),
  ];
}
