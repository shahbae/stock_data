import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import 'package:stock_data/core/utils/currency_formatter.dart';
import 'package:stock_data/core/utils/number_formatter.dart';
import 'package:stock_data/features/product/presentation/widgets/form_row.dart';
import '../../../../core/utils/rupiah_input_formatter.dart';
import '../../../../core/utils/stock_input_formatter.dart';

import '../../application/product_provider.dart';
import '../../domain/product.dart';

class ProductFormPage extends StatefulWidget {
  final Product? product;

  const ProductFormPage({super.key, this.product});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _stockController;
  late final TextEditingController _priceController;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.product?.name ?? '');

    _stockController = TextEditingController(
      text: widget.product == null
          ? ''
          : NumberFormatter.format(widget.product!.stock),
    );

    _priceController = TextEditingController(
      text: widget.product == null
          ? ''
          : CurrencyFormatter.formatRupiah(widget.product!.price),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _stockController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final name = _nameController.text.trim();
    final stock = NumberFormatter.parse(_stockController.text);
    final price = CurrencyFormatter.parseRupiah(_priceController.text);

    final provider = context.read<ProductProvider>();

    final isDuplicate = provider.isNameExists(
      name,
      ignoreId: widget.product?.id,
    );

    if (isDuplicate) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama produk sudah terdaftar')),
      );
      return;
    }

    if (widget.product == null) {
      await provider.addProduct(name: name, stock: stock, price: price);
    } else {
      await provider.updateProduct(
        Product(id: widget.product!.id, name: name, stock: stock, price: price),
      );
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.product == null
              ? 'Produk berhasil ditambahkan'
              : 'Produk berhasil diperbarui',
        ),
      ),
    );

    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        elevation: 0,
        titleSpacing: 24,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              widget.product == null ? 'Tambah Produk' : 'Edit Produk',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            Text(
              widget.product == null
                  ? 'Isi data produk baru'
                  : 'Perbarui informasi produk',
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

      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FormRow(
                    label: 'Nama Produk',
                    child: TextFormField(
                      controller: _nameController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Nama produk wajib diisi';
                        }
                        return null;
                      },
                    ),
                  ),

                  FormRow(
                    label: 'Jumlah Stok',
                    child: TextFormField(
                      controller: _stockController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [StockInputFormatter()],
                      validator: (value) {
                        final stock = NumberFormatter.parse(value ?? '');
                        if (stock <= 0) {
                          return 'Stok harus lebih dari 0';
                        }
                        return null;
                      },
                    ),
                  ),

                  FormRow(
                    label: 'Harga Jual',
                    child: TextFormField(
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [RupiahInputFormatter()],
                      validator: (value) {
                        final price = CurrencyFormatter.parseRupiah(
                          value ?? '',
                        );
                        if (price <= 0) {
                          return 'Harga harus lebih dari 0';
                        }
                        return null;
                      },
                    ),
                  ),

                  const SizedBox(height: 32),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => context.pop(),
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(
                            context,
                          ).colorScheme.onSurfaceVariant,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                        ),
                        child: const Text(
                          'Batal',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton(
                        onPressed: _submit,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Simpan',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ),
                    ],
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
