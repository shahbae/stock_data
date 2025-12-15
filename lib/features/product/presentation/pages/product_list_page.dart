import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../application/product_provider.dart';
import '../../../../core/utils/number_formatter.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../widgets/product_empty_state.dart';
import '../widgets/product_table_header.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  Future<void> _confirmDelete(BuildContext context, String productId) async {
    final productProvider = context.read<ProductProvider>();

    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Produk'),
        content: const Text('Apakah Anda yakin ingin menghapus produk ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (result == true) {
      productProvider.deleteProduct(productId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>().products;
    final borderColor = Theme.of(context).dividerColor;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        elevation: 0,
        titleSpacing: 24,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Stok Produk',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            Text(
              'Manajemen data produk',
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: Theme.of(context).dividerColor,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/form'),
        tooltip: 'Tambah Produk',
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        elevation: 1,
        icon: const Icon(Icons.add, size: 20),
        label: const Text(
          'Tambah Produk',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // ⬇️ TOP-ALIGNED (ERP CORRECT)
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: products.isEmpty
                ? const ProductEmptyState()
                : Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: borderColor),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /// HEADER
                        const ProductTableHeader(),

                        /// BODY (height mengikuti data)
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxHeight: 420),
                          child: SingleChildScrollView(
                            child: Column(
                              children: products.map((product) {
                                return Column(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        context.push('/form', extra: product);
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 10,
                                          horizontal: 12,
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              flex: 4,
                                              child: Text(
                                                product.name,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Text(
                                                NumberFormatter.format(
                                                  product.stock,
                                                ),
                                                textAlign: TextAlign.right,
                                              ),
                                            ),
                                            Expanded(
                                              flex: 3,
                                              child: Text(
                                                CurrencyFormatter.formatRupiah(
                                                  product.price,
                                                ),
                                                textAlign: TextAlign.right,
                                              ),
                                            ),
                                            SizedBox(
                                              width: 48,
                                              child: IconButton(
                                                tooltip: 'Hapus',
                                                icon: Icon(
                                                  Icons.delete_outline,
                                                  color: Theme.of(
                                                    context,
                                                  ).colorScheme.error,
                                                ),
                                                onPressed: () => _confirmDelete(
                                                  context,
                                                  product.id,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Divider(height: 1, color: borderColor),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
