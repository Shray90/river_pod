# TODO

## Himalayan Brew Coffee App (Riverpod)
- [x] Create immutable model(s): menu items + CartState with addItem/removeItem/clear

- [ ] Create Riverpod providers:
  - [ ] Menu items provider (read-only)
  - [ ] Cart notifier provider (NotifierProvider) holding CartState
- [ ] Create UI screen (ConsumerWidget) with selective rebuilding:
  - [ ] AppBar cart badge rebuilds only on total item count
  - [ ] Each row rebuilds only on that item quantity
  - [ ] Bottom total price rebuilds only on total price
  - [ ] Place order disabled when cart empty; clears cart + shows SnackBar
- [ ] Optional: wire the new screen into `lib/screens/dashboard_screen.dart`
- [ ] Run `flutter analyze` and `flutter test` (or `flutter run`)

