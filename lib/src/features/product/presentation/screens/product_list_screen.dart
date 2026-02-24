import 'package:flutter/material.dart';
import 'package:flutter_assignment/src/app/routes/app_routes.dart';
import 'package:flutter_assignment/src/core/theme/app_colors.dart';
import 'package:flutter_assignment/src/core/utils/app_responsive.dart';
import 'package:flutter_assignment/src/core/widgets/app_shimmer.dart';
import 'package:flutter_assignment/src/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_assignment/src/features/cart/presentation/providers/cart_provider.dart';
import 'package:flutter_assignment/src/features/product/domain/entities/product.dart';
import 'package:flutter_assignment/src/features/product/presentation/providers/product_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

class ProductListScreen extends ConsumerStatefulWidget {
  const ProductListScreen({super.key});

  @override
  ConsumerState<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends ConsumerState<ProductListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppResponsive rs = AppResponsive(context);
    final AsyncValue<List<Product>> productsState = ref.watch(productsProvider);
    final List<CartItem> cartItems = ref.watch(cartProvider);

    return Scaffold(
      backgroundColor: AppColors.surfaceBackground,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: rs.w(16),
        title: Text(
          'Products',
          style: TextStyle(fontSize: rs.sp(24), fontWeight: FontWeight.w700),
        ),
        actions: <Widget>[SizedBox(width: rs.w(8))],
      ),
      body: productsState.when(
        data: (List<Product> products) {
          if (products.isEmpty) {
            return const Center(child: Text('No products found'));
          }

          final List<String> categories = <String>[
            'All',
            ...products
                .map((Product product) => _capitalize(product.category))
                .toSet()
                .toList()
              ..sort(),
          ];

          final String query = _searchController.text.trim().toLowerCase();
          final List<Product> filteredProducts =
              products.where((Product product) {
                  final bool categoryMatches =
                      _selectedCategory == 'All' ||
                      _capitalize(product.category) == _selectedCategory;
                  final bool searchMatches =
                      query.isEmpty ||
                      product.title.toLowerCase().contains(query) ||
                      product.brand.toLowerCase().contains(query);
                  return categoryMatches && searchMatches;
                }).toList()
                ..sort((Product a, Product b) => b.rating.compareTo(a.rating));

          return RefreshIndicator(
            onRefresh: () async => ref.refresh(productsProvider.future),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                rs.w(16),
                rs.h(8),
                rs.w(16),
                rs.h(8),
              ),
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        height: rs.h(44),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFEFF4),
                          borderRadius: BorderRadius.circular(rs.r(12)),
                        ),
                        child: TextField(
                          controller: _searchController,
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            hintText: 'Search products',
                            prefixIcon: Icon(
                              Icons.search_rounded,
                              size: rs.r(20),
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: rs.h(11),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: rs.h(12)),
                SizedBox(
                  height: rs.h(32),
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (BuildContext context, int index) {
                      final String category = categories[index];
                      final bool selected = category == _selectedCategory;
                      return GestureDetector(
                        onTap: () =>
                            setState(() => _selectedCategory = category),
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: rs.w(12)),
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.primary
                                : const Color(0xFFEFEFF4),
                            borderRadius: BorderRadius.circular(rs.r(14)),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            category,
                            style: TextStyle(
                              fontSize: rs.sp(12),
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF626170),
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) =>
                        SizedBox(width: rs.w(8)),
                    itemCount: categories.length,
                  ),
                ),
                SizedBox(height: rs.h(10)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      '${filteredProducts.length} products',
                      style: TextStyle(
                        fontSize: rs.sp(12),
                        color: Color(0xFF9896A3),
                      ),
                    ),
                    const SizedBox.shrink(),
                  ],
                ),
                SizedBox(height: rs.h(8)),
                if (filteredProducts.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 80),
                    child: Center(child: Text('No matching products found')),
                  ),
                ...filteredProducts.map((Product product) {
                  final int quantity = cartItems
                      .where((CartItem item) => item.product.id == product.id)
                      .fold<int>(
                        0,
                        (int sum, CartItem item) => sum + item.quantity,
                      );
                  return Padding(
                    padding: EdgeInsets.only(bottom: rs.h(10)),
                    child: Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(rs.r(14)),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(rs.r(14)),
                        onTap: () => Get.toNamed(
                          AppRoutes.productDetail,
                          arguments: product.id,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(rs.r(10)),
                          child: Row(
                            children: <Widget>[
                              ClipRRect(
                                borderRadius: BorderRadius.circular(rs.r(10)),
                                child: Image.network(
                                  product.thumbnail,
                                  width: rs.w(60),
                                  height: rs.w(60),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(width: rs.w(10)),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      product.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: rs.sp(14),
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1F1F28),
                                      ),
                                    ),
                                    SizedBox(height: rs.h(3)),
                                    Text(
                                      '${product.brand} • ${_capitalize(product.category)}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: rs.sp(12),
                                        color: Color(0xFF8B8797),
                                      ),
                                    ),
                                    SizedBox(height: rs.h(3)),
                                    Row(
                                      children: <Widget>[
                                        Icon(
                                          Icons.star_rounded,
                                          color: Color(0xFFF7B24D),
                                          size: rs.r(14),
                                        ),
                                        SizedBox(width: rs.w(2)),
                                        Text(
                                          '${product.rating} • ${_reviewLabel(product.id)}',
                                          style: TextStyle(
                                            fontSize: rs.sp(11),
                                            color: Color(0xFF8B8797),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: rs.w(8)),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: <Widget>[
                                  Text(
                                    '\$${product.price}',
                                    style: TextStyle(
                                      fontSize: rs.sp(18),
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF1F1F28),
                                    ),
                                  ),
                                  SizedBox(height: rs.h(8)),
                                  SizedBox(
                                    height: rs.h(32),
                                    child: ElevatedButton(
                                      onPressed: () => ref
                                          .read(cartProvider.notifier)
                                          .addToCart(product),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primary,
                                        foregroundColor: Colors.white,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            rs.r(12),
                                          ),
                                        ),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: rs.w(14),
                                        ),
                                      ),
                                      child: Text(
                                        quantity > 0
                                            ? '+ Add ($quantity)'
                                            : '+ Add',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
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
                  'Failed to load products.\n$error',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => ref.refresh(productsProvider),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
        loading: () => const ProductListShimmer(),
      ),
    );
  }

  String _capitalize(String value) {
    if (value.isEmpty) {
      return value;
    }
    return value[0].toUpperCase() + value.substring(1).toLowerCase();
  }

  String _reviewLabel(int seed) {
    final int reviews = (seed * 174) % 2500 + 300;
    if (reviews >= 1000) {
      final double compact = reviews / 1000;
      return '${compact.toStringAsFixed(1)}k reviews';
    }
    return '$reviews reviews';
  }
}
