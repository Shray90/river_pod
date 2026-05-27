import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_starter/models/himalayan_brew_menu.dart';
import 'package:riverpod_starter/providers/himalayan_brew_providers.dart';



class HimalayanBrewMenuScreen extends ConsumerWidget {
  const HimalayanBrewMenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuItems = ref.watch(menuItemsProvider);

    final cartTotalItems = ref.watch(
      cartNotifierProvider.select((s) => s.totalItems),
    );

    final cartTotalPriceNpr = ref.watch(
      cartNotifierProvider.select((s) => s.totalPriceNpr),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                onPressed: cartTotalItems == 0
                    ? null
                    : () {
                        // no-op (menu screen milestone)
                      },
                icon: const Icon(Icons.shopping_cart),
              ),
              if (cartTotalItems > 0)
                Positioned(
                  right: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                    child: Text(
                      '$cartTotalItems',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        itemCount: menuItems.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),

        itemBuilder: (context, index) {
          final item = menuItems[index];

          final quantity = ref.watch(
            cartNotifierProvider.select((s) => s.quantities[item] ?? 0),
          );

          return _MenuRow(
            item: item,
            quantity: quantity,
            onAdd: () => ref.read(cartNotifierProvider.notifier).addItem(item),
            onRemove: () => ref.read(cartNotifierProvider.notifier).removeItem(item),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 16,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    'Total: NPR $cartTotalPriceNpr',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: cartTotalItems == 0
                      ? null
                      : () {
                          ref.read(cartNotifierProvider.notifier).clear();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Order placed!'),
                            ),
                          );
                        },
                  child: const Text('Place order'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  final CoffeeItem item;
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const _MenuRow({
    required this.item,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.displayName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'NPR ${item.priceNpr}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: quantity == 0 ? null : onRemove,
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                Container(
                  width: 34,
                  alignment: Alignment.center,
                  child: Text(
                    '$quantity',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

