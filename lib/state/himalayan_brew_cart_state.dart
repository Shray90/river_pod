import 'package:riverpod_starter/models/himalayan_brew_menu.dart';

class CartState {
  final Map<CoffeeItem, int> quantities;

  const CartState({required this.quantities});

  const CartState.initial() : quantities = const {};

  int quantityOf(CoffeeItem item) => quantities[item] ?? 0;

  int get totalItems => quantities.values.fold(0, (sum, qty) => sum + qty);

  int get totalPriceNpr => quantities.entries.fold(
        0,
        (sum, entry) => sum + entry.value * entry.key.priceNpr,
      );

  CartState copyWith({Map<CoffeeItem, int>? quantities}) {
    return CartState(quantities: quantities ?? this.quantities);
  }
}

