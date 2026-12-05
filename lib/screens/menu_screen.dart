import 'package:flutter/material.dart';

import '../data/menu_data.dart';
import '../models/cart_entry.dart';
import '../theme/app_theme.dart';
import '../widgets/category_tabs.dart';
import '../widgets/menu_header.dart';
import '../widgets/menu_item_card.dart';
import '../widgets/order_summary_bar.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Map<String, CartEntry> _cart = {};

  String? _selectedCategoryId;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _optionKey(MenuItem item, PriceOption option) =>
      '${item.id}_${option.label ?? 'default'}';

  int _quantityFor(MenuItem item, PriceOption option) =>
      _cart[_optionKey(item, option)]?.quantity ?? 0;

  void _addOption(MenuItem item, PriceOption option) {
    final key = _optionKey(item, option);
    setState(() {
      final existing = _cart[key];
      if (existing != null) {
        _cart[key] = existing.copyWith(quantity: existing.quantity + 1);
      } else {
        _cart[key] = CartEntry(item: item, option: option, quantity: 1);
      }
    });
  }

  void _removeOption(MenuItem item, PriceOption option) {
    final key = _optionKey(item, option);
    final existing = _cart[key];
    if (existing == null) return;
    setState(() {
      if (existing.quantity <= 1) {
        _cart.remove(key);
      } else {
        _cart[key] = existing.copyWith(quantity: existing.quantity - 1);
      }
    });
  }

  void _clearCart() {
    setState(() {
      _cart.clear();
    });
  }

  List<MenuCategory> get _visibleCategories {
    if (_selectedCategoryId == null) return menuCategories;
    return menuCategories
        .where((category) => category.id == _selectedCategoryId)
        .toList();
  }

  List<MenuItem> _itemsForCategory(String categoryId) {
    final query = _searchQuery.trim();
    return menuItems.where((item) {
      if (item.categoryId != categoryId) return false;
      if (query.isEmpty) return true;
      return item.name.contains(query) || item.description.contains(query);
    }).toList();
  }

  int get _totalCount =>
      _cart.values.fold<int>(0, (sum, entry) => sum + entry.quantity);

  num get _totalPrice =>
      _cart.values.fold<num>(0, (sum, entry) => sum + entry.lineTotal);

  @override
  Widget build(BuildContext context) {
    final sections = <Widget>[];
    for (final category in _visibleCategories) {
      final items = _itemsForCategory(category.id);
      if (items.isEmpty) continue;
      sections.add(
        _CategorySection(
          category: category,
          items: items,
          quantityFor: _quantityFor,
          onAdd: _addOption,
          onRemove: _removeOption,
        ),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: MenuHeader(
                  searchController: _searchController,
                  searchQuery: _searchQuery,
                  onSearchChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  onClearSearch: () {
                    _searchController.clear();
                    setState(() {
                      _searchQuery = '';
                    });
                  },
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 16, bottom: 8),
                  child: CategoryTabs(
                    selectedCategoryId: _selectedCategoryId,
                    onSelectCategory: (categoryId) {
                      setState(() {
                        _selectedCategoryId = categoryId;
                      });
                    },
                  ),
                ),
              ),
              if (sections.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 52,
                            color: AppTheme.textSecondary.withValues(alpha: 0.6),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'لا توجد أصناف مطابقة لبحثك',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                                _selectedCategoryId = null;
                              });
                            },
                            child: const Text('عرض كل المنيو'),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                SliverToBoxAdapter(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1080),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          MediaQuery.sizeOf(context).width < 520 ? 16 : 24,
                          10,
                          MediaQuery.sizeOf(context).width < 520 ? 16 : 24,
                          _totalCount > 0 ? 96 : 32,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ...sections,
                            const SizedBox(height: 16),
                            const _MenuFooter(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: OrderSummaryBar(
              entries: _cart.values.toList(),
              totalCount: _totalCount,
              totalPrice: _totalPrice,
              onIncrement: (entry) => _addOption(entry.item, entry.option),
              onDecrement: (entry) => _removeOption(entry.item, entry.option),
              onClear: _clearCart,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategorySection extends StatelessWidget {
  const _CategorySection({
    required this.category,
    required this.items,
    required this.quantityFor,
    required this.onAdd,
    required this.onRemove,
  });

  final MenuCategory category;
  final List<MenuItem> items;
  final int Function(MenuItem item, PriceOption option) quantityFor;
  final void Function(MenuItem item, PriceOption option) onAdd;
  final void Function(MenuItem item, PriceOption option) onRemove;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.emberSoft,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    category.icon,
                    size: 20,
                    color: AppTheme.emberPrimary,
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    category.title,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.cardBorder),
                  ),
                  child: Text(
                    '${items.length}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 960
                  ? 3
                  : constraints.maxWidth >= 640
                      ? 2
                      : 1;

              if (columns == 1) {
                return Column(
                  children: [
                    for (int i = 0; i < items.length; i++) ...[
                      MenuItemCard(
                        item: items[i],
                        quantityForOption: (opt) => quantityFor(items[i], opt),
                        onAddOption: (opt) => onAdd(items[i], opt),
                        onRemoveOption: (opt) => onRemove(items[i], opt),
                      ),
                      if (i != items.length - 1) const SizedBox(height: 12),
                    ],
                  ],
                );
              }

              final rows = <Widget>[];
              for (int i = 0; i < items.length; i += columns) {
                rows.add(
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (int col = 0; col < columns; col++) ...[
                        if (col > 0) const SizedBox(width: 12),
                        Expanded(
                          child: i + col < items.length
                              ? MenuItemCard(
                                  item: items[i + col],
                                  quantityForOption: (opt) =>
                                      quantityFor(items[i + col], opt),
                                  onAddOption: (opt) =>
                                      onAdd(items[i + col], opt),
                                  onRemoveOption: (opt) =>
                                      onRemove(items[i + col], opt),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ],
                  ),
                );
                if (i + columns < items.length) {
                  rows.add(const SizedBox(height: 12));
                }
              }
              return Column(children: rows);
            },
          ),
        ],
      ),
    );
  }
}

class _MenuFooter extends StatelessWidget {
  const _MenuFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.cardBorder),
      ),
      child: Column(
        children: [
          const Text(
            RestaurantInfo.name,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            RestaurantInfo.address,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'للطلبات والتوصيل: ${RestaurantInfo.phones.join(' • ')}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppTheme.emberPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'للمقترحات والشكاوى: ${RestaurantInfo.complaintsPhone}',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

