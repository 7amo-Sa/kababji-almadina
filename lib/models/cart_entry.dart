import '../data/menu_data.dart';

class CartEntry {
  const CartEntry({
    required this.item,
    required this.option,
    required this.quantity,
  });

  final MenuItem item;
  final PriceOption option;
  final int quantity;

  String get key => '${item.id}_${option.label ?? 'default'}';

  String get displayName =>
      option.label != null ? '${item.name} (${option.label})' : item.name;

  num get lineTotal => option.price * quantity;

  String get formattedLineTotal => formatEgp(lineTotal);

  CartEntry copyWith({int? quantity}) {
    return CartEntry(
      item: item,
      option: option,
      quantity: quantity ?? this.quantity,
    );
  }
}
