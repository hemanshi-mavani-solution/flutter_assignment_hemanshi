import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/app/routes/app_routes.dart';
import 'package:flutter_assignment/src/core/theme/app_colors.dart';
import 'package:flutter_assignment/src/core/utils/app_responsive.dart';
import 'package:flutter_assignment/src/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_assignment/src/features/cart/presentation/providers/cart_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppResponsive rs = AppResponsive(context);
    final List<CartItem> cartItems = ref.watch(cartProvider);
    final CartNotifier cartNotifier = ref.read(cartProvider.notifier);
    final num total = cartItems.fold<num>(
      0,
      (num sum, CartItem item) => sum + (item.product.price * item.quantity),
    );

    return Scaffold(
      backgroundColor: AppColors.surfaceBackground,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceBackground,
        elevation: 0,
        titleSpacing: rs.w(16),
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'Cart',
          style: TextStyle(fontSize: rs.sp(24), fontWeight: FontWeight.w700),
        ),
      ),
      body: cartItems.isEmpty
          ? _EmptyCartView(
              onStartShopping: () => Get.offNamed(AppRoutes.products),
            )
          : SafeArea(
              child: Column(
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: rs.w(16), vertical: rs.h(4)),
                  child: Row(
                    children: <Widget>[
                      Text(
                        '${cartItems.length} items',
                        style: TextStyle(
                          fontSize: rs.sp(14),
                          color: Color(0xFF9A9AA2),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.fromLTRB(rs.w(16), rs.h(12), rs.w(16), rs.h(12)),
                    itemCount: cartItems.length,
                    separatorBuilder: (BuildContext context, int index) => SizedBox(height: rs.h(12)),
                    itemBuilder: (BuildContext context, int index) {
                      final CartItem item = cartItems[index];
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(rs.r(12)),
                        ),
                        padding: EdgeInsets.all(rs.r(10)),
                        child: Row(
                          children: <Widget>[
                            ClipRRect(
                              borderRadius: BorderRadius.circular(rs.r(6)),
                              child: Image.network(
                                item.product.thumbnail,
                                width: rs.w(70),
                                height: rs.w(70),
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: rs.w(12)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    item.product.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: rs.sp(16),
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF23242A),
                                    ),
                                  ),
                                  SizedBox(height: rs.h(3)),
                                  Text(
                                    'Colour: ${item.product.brand} | Item #${12000 + item.product.id}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: rs.sp(12),
                                      color: Color(0xFF9A9AA2),
                                    ),
                                  ),
                                  SizedBox(height: rs.h(10)),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: <Widget>[
                                      Text(
                                        '\$${(item.product.price * item.quantity).toStringAsFixed(2)}',
                                        style: TextStyle(
                                          fontSize: rs.sp(28),
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF23242A),
                                        ),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFF2F2F4),
                                          borderRadius: BorderRadius.circular(rs.r(18)),
                                        ),
                                        child: Row(
                                          children: <Widget>[
                                            IconButton(
                                              visualDensity: VisualDensity.compact,
                                              onPressed: () =>
                                                  cartNotifier.removeFromCart(item.product.id),
                                              icon: Icon(Icons.remove, size: rs.r(18)),
                                            ),
                                            Text(
                                              '${item.quantity}',
                                              style: TextStyle(
                                                fontSize: rs.sp(15),
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            IconButton(
                                              visualDensity: VisualDensity.compact,
                                              onPressed: () => cartNotifier.addToCart(item.product),
                                              icon: Icon(Icons.add, size: rs.r(18)),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(rs.w(16), rs.h(4), rs.w(16), rs.h(16)),
                  child: Column(
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            'Sub total',
                            style: TextStyle(
                              fontSize: rs.sp(22),
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF23242A),
                            ),
                          ),
                          Text(
                            '\$${total.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: rs.sp(36),
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF23242A),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: rs.h(8)),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          '(Total does not include shipping)',
                          style: TextStyle(
                            fontSize: rs.sp(11),
                            color: Color(0xFF9A9AA2),
                          ),
                        ),
                      ),
                      SizedBox(height: rs.h(16)),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size.fromHeight(rs.h(52)),
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(rs.r(8)),
                            ),
                          ),
                          child: Text(
                            'Check out',
                            style: TextStyle(fontSize: rs.sp(18), fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            ),
    );
  }
}

class _EmptyCartView extends StatelessWidget {
  const _EmptyCartView({
    required this.onStartShopping,
  });

  final VoidCallback onStartShopping;

  @override
  Widget build(BuildContext context) {
    final AppResponsive rs = AppResponsive(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: rs.w(16)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              height: rs.r(112),
              width: rs.r(112),
              decoration: const BoxDecoration(
                color: Color(0xFFF1F1F3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_cart_outlined,
                size: rs.r(52),
                color: const Color(0xFF9BA0AE),
              ),
            ),
            SizedBox(height: rs.h(22)),
            Text(
              'Your Cart is Empty',
              style: TextStyle(
                fontSize: rs.sp(30),
                fontWeight: FontWeight.w700,
                color: const Color(0xFF20232C),
              ),
            ),
            SizedBox(height: rs.h(10)),
            Text(
              "Looks like you haven't added any\nproducts to your cart yet.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: rs.sp(16),
                color: const Color(0xFFA6A4AF),
                fontWeight: FontWeight.w500,
                height: 1.45,
              ),
            ),
            SizedBox(height: rs.h(24)),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onStartShopping,
                style: ElevatedButton.styleFrom(
                  minimumSize: Size.fromHeight(rs.h(52)),
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(rs.r(8)),
                  ),
                ),
                child: Text(
                  'Start Shopping  ->',
                  style: TextStyle(fontSize: rs.sp(18), fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
