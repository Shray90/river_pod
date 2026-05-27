enum CoffeeItem {
  latte,
  espresso,
  cappuccino,
  americano,
  mocha,
}

extension CoffeeItemX on CoffeeItem {
  String get displayName => switch (this) {
        CoffeeItem.latte => 'Latte',
        CoffeeItem.espresso => 'Espresso',
        CoffeeItem.cappuccino => 'Cappuccino',
        CoffeeItem.americano => 'Americano',
        CoffeeItem.mocha => 'Mocha',
      };

  int get priceNpr => switch (this) {
        CoffeeItem.latte => 120,
        CoffeeItem.espresso => 140,
        CoffeeItem.cappuccino => 150,
        CoffeeItem.americano => 110,
        CoffeeItem.mocha => 160,
      };
}

