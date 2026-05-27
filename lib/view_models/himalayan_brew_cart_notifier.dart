import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:riverpod_starter/models/himalayan_brew_menu.dart';
import 'package:riverpod_starter/state/himalayan_brew_cart_state.dart';

class CartNotifier extends Notifier<CartState> {
  @override
  CartState build() => const CartState.initial();

  void addItem(CoffeeItem item) {
    final current = state.quantityOf(item);
    final nextQty = current + 1;

    final updated = Map<CoffeeItem, int>.from(state.quantities);
    updated[item] = nextQty;

    state = state.copyWith(quantities: Map.unmodifiable(updated));
  }

  void removeItem(CoffeeItem item) {
    final current = state.quantityOf(item);
    if (current == 0) return;

    final nextQty = current - 1;
    final updated = Map<CoffeeItem, int>.from(state.quantities);

    if (nextQty == 0) {
      updated.remove(item);
    } else {
      updated[item] = nextQty;
    }

    state = state.copyWith(quantities: Map.unmodifiable(updated));
  }

  void clear() {
    state = const CartState.initial();
  }
}


