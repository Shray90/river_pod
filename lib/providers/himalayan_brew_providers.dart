import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_starter/models/himalayan_brew_menu.dart';
import 'package:riverpod_starter/state/himalayan_brew_cart_state.dart';
import 'package:riverpod_starter/view_models/himalayan_brew_cart_notifier.dart';

final menuItemsProvider = Provider<List<CoffeeItem>>((_) => CoffeeItem.values);

final cartNotifierProvider = NotifierProvider<CartNotifier, CartState>(() => CartNotifier());

