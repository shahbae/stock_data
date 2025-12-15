import 'package:go_router/go_router.dart';
import '../features/product/presentation/pages/product_list_page.dart';
import '../features/product/presentation/pages/product_form_page.dart';
import '../features/product/domain/product.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const ProductListPage()),
    GoRoute(
      path: '/form',
      builder: (context, state) {
        final product = state.extra as Product?;
        return ProductFormPage(product: product);
      },
    ),
  ],
);
