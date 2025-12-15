import 'package:flutter/material.dart';

class ProductTableHeader extends StatelessWidget {
  const ProductTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderColor = theme.dividerColor;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceVariant,
        border: Border(bottom: BorderSide(color: borderColor)),
      ),
      child: DefaultTextStyle(
        style: theme.textTheme.labelMedium!.copyWith(
          fontWeight: FontWeight.w700,
        ),
        child: Row(
          children: const [
            Expanded(flex: 4, child: Text('Produk')),
            Expanded(flex: 2, child: Text('Stok', textAlign: TextAlign.right)),
            Expanded(flex: 3, child: Text('Harga', textAlign: TextAlign.right)),
            SizedBox(width: 48),
          ],
        ),
      ),
    );
  }
}
