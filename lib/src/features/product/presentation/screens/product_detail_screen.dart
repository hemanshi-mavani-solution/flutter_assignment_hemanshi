import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/core/utils/app_responsive.dart';
import 'package:flutter_assignment/src/core/widgets/app_shimmer.dart';
import 'package:flutter_assignment/src/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_assignment/src/features/cart/presentation/providers/cart_provider.dart';
import 'package:flutter_assignment/src/features/product/domain/entities/product.dart';
import 'package:flutter_assignment/src/features/product/presentation/providers/product_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppResponsive rs = AppResponsive(context);
    final Object? arg = Get.arguments;
    if (arg is! int) {
      return const Scaffold(body: Center(child: Text('Invalid product id.')));
    }

    final AsyncValue<Product> productState = ref.watch(
      productDetailProvider(arg),
    );
    final List<CartItem> cartItems = ref.watch(cartProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F7F8),
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios_new_rounded, size: rs.r(18)),
        ),
        title: Text(
          'Product Detail',
          style: TextStyle(fontSize: rs.sp(22), fontWeight: FontWeight.w600),
        ),
      ),
      body: productState.when(
        data: (Product product) {
          final int quantity = cartItems
              .where((CartItem item) => item.product.id == product.id)
              .fold<int>(0, (int sum, CartItem item) => sum + item.quantity);

          return ListView(
            padding: EdgeInsets.fromLTRB(rs.w(16), rs.h(8), rs.w(16), rs.h(16)),
            children: <Widget>[
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F8FA),
                  borderRadius: BorderRadius.circular(rs.r(8)),
                  border: Border.all(color: const Color(0xFFE7E7EC)),
                ),
                padding: EdgeInsets.all(rs.r(10)),
                child: AspectRatio(
                  aspectRatio: 1.15,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(rs.r(8)),
                    child: Image.network(
                      product.images.isNotEmpty
                          ? product.images.first
                          : product.thumbnail,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              SizedBox(height: rs.h(16)),
              Text(
                product.title,
                style: TextStyle(
                  fontSize: rs.sp(38),
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF20232C),
                  height: 1.15,
                ),
              ),
              SizedBox(height: rs.h(10)),
              Text(
                product.description,
                style: TextStyle(
                  fontSize: rs.sp(14),
                  color: Color(0xFFA6A4AF),
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
              ),
              SizedBox(height: rs.h(14)),
              Text(
                'Category: ${_titleCase(product.category)}',
                style: TextStyle(fontSize: rs.sp(13)),
              ),
              SizedBox(height: rs.h(2)),
              Text(
                'Brand: ${product.brand}',
                style: TextStyle(fontSize: rs.sp(13)),
              ),
              SizedBox(height: rs.h(2)),
              Row(
                children: <Widget>[
                  Text(
                    'Rating: ${product.rating}',
                    style: TextStyle(fontSize: rs.sp(13)),
                  ),
                  SizedBox(width: rs.w(2)),
                  Icon(
                    Icons.star_rounded,
                    color: const Color(0xFFF4B24B),
                    size: rs.r(15),
                  ),
                ],
              ),
              SizedBox(height: rs.h(14)),
              Text(
                '\$${product.price.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: rs.sp(40),
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF20232C),
                ),
              ),
              SizedBox(height: rs.h(14)),
              Row(
                children: <Widget>[
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () =>
                          ref.read(cartProvider.notifier).addToCart(product),
                      icon: Icon(
                        Icons.add_shopping_cart_outlined,
                        size: rs.r(18),
                      ),
                      label: const Text('Add to cart'),
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        minimumSize: Size.fromHeight(rs.h(44)),
                        backgroundColor: const Color(0xFFEFF4F2),
                        foregroundColor: const Color(0xFF1A202C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(rs.r(10)),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: rs.w(12)),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: quantity > 0
                          ? () => ref
                                .read(cartProvider.notifier)
                                .removeFromCart(product.id)
                          : null,
                      icon: Icon(
                        Icons.remove_shopping_cart_outlined,
                        size: rs.r(18),
                      ),
                      label: Text('Remove ($quantity)'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: Size.fromHeight(rs.h(44)),
                        foregroundColor: const Color(0xFF1A202C),
                        side: const BorderSide(color: Color(0xFFE2E1E8)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(rs.r(10)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
        error: (Object error, StackTrace stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  'Failed to load product.\n$error',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => ref.invalidate(productDetailProvider(arg)),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
        loading: () => const ProductDetailShimmer(),
      ),
    );
  }

  String _titleCase(String value) {
    if (value.isEmpty) {
      return value;
    }
    return value[0].toUpperCase() + value.substring(1).toLowerCase();
  }
}
