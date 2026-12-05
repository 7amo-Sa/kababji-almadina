import 'package:flutter/material.dart';

import '../data/menu_data.dart';
import '../models/cart_entry.dart';
import '../theme/app_theme.dart';

class OrderSummaryBar extends StatelessWidget {
  const OrderSummaryBar({
    super.key,
    required this.entries,
    required this.totalCount,
    required this.totalPrice,
    required this.onIncrement,
    required this.onDecrement,
    required this.onClear,
  });

  final List<CartEntry> entries;
  final int totalCount;
  final num totalPrice;
  final ValueChanged<CartEntry> onIncrement;
  final ValueChanged<CartEntry> onDecrement;
  final VoidCallback onClear;

  void _openDetails(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 42,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppTheme.cardBorder,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      const Icon(
                        Icons.receipt_long_rounded,
                        color: AppTheme.emberPrimary,
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'حاسبة الطلب',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          onClear();
                          Navigator.of(sheetContext).pop();
                        },
                        icon: const Icon(Icons.delete_outline_rounded, size: 18),
                        label: const Text('مسح الكل'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppTheme.emberPrimary,
                        ),
                      ),
                    ],
                  ),
                  const Divider(color: AppTheme.cardBorder),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 340),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: entries.length,
                      separatorBuilder: (_, _) =>
                          const Divider(height: 1, color: Color(0xFFF2ECE4)),
                      itemBuilder: (_, index) {
                        final entry = entries[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      entry.displayName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14.5,
                                        color: AppTheme.textPrimary,
                                      ),
                                    ),
                                    Text(
                                      '${entry.option.formattedPrice} ج.م × ${entry.quantity}',
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        color: AppTheme.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '${entry.formattedLineTotal} ج.م',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14.5,
                                  color: AppTheme.emberPrimary,
                                ),
                              ),
                              const SizedBox(width: 10),
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                onPressed: () {
                                  onDecrement(entry);
                                  if (entries.length == 1 && entry.quantity <= 1) {
                                    Navigator.of(sheetContext).pop();
                                  }
                                },
                                icon: const Icon(
                                  Icons.remove_circle_outline_rounded,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                onPressed: () => onIncrement(entry),
                                icon: const Icon(
                                  Icons.add_circle_outline_rounded,
                                  color: AppTheme.emberPrimary,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const Divider(color: AppTheme.cardBorder),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'الإجمالي التقديري ($totalCount صنف)',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        '${formatEgp(totalPrice)} ج.م',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.emberPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'اعرض القائمة للكابتن أو اطلب عبر الهاتف مباشرة',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (totalCount == 0) return const SizedBox.shrink();

    return SafeArea(
      top: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Material(
              color: AppTheme.charcoalDark,
              elevation: 8,
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                onTap: () => _openDetails(context),
                borderRadius: BorderRadius.circular(18),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 13,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.emberPrimary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$totalCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'عرض تفاصيل اختيارك',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 14.5,
                          ),
                        ),
                      ),
                      Text(
                        '${formatEgp(totalPrice)} ج.م',
                        style: const TextStyle(
                          color: AppTheme.goldAccent,
                          fontWeight: FontWeight.w800,
                          fontSize: 16.5,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.keyboard_arrow_up_rounded,
                        color: Colors.white70,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

