import 'package:flutter_assignment/src/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_assignment/src/features/product/domain/entities/product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super(const <CartItem>[]);

  void addToCart(Product product) {
    final int existingIndex = state.indexWhere((CartItem e) => e.product.id == product.id);
    if (existingIndex == -1) {
      state = <CartItem>[...state, CartItem(product: product, quantity: 1)];
      return;
    }

    final List<CartItem> updated = <CartItem>[...state];
    final CartItem existing = updated[existingIndex];
    updated[existingIndex] = existing.copyWith(quantity: existing.quantity + 1);
    state = updated;
  }

  void removeFromCart(int productId) {
    final int existingIndex = state.indexWhere((CartItem e) => e.product.id == productId);
    if (existingIndex == -1) {
      return;
    }

    final List<CartItem> updated = <CartItem>[...state];
    final CartItem existing = updated[existingIndex];
    if (existing.quantity == 1) {
      updated.removeAt(existingIndex);
    } else {
      updated[existingIndex] = existing.copyWith(quantity: existing.quantity - 1);
    }
    state = updated;
  }

  int quantityFor(int productId) {
    for (final CartItem item in state) {
      if (item.product.id == productId) {
        return item.quantity;
      }
    }
    return 0;
  }

  num get totalAmount => state.fold<num>(
        0,
        (num sum, CartItem item) => sum + (item.product.price * item.quantity),
      );
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>(
  (Ref ref) => CartNotifier(),
);

final cartTotalItemsProvider = Provider<int>(
  (Ref ref) => ref.watch(cartProvider).fold<int>(0, (int sum, CartItem item) => sum + item.quantity),
);
