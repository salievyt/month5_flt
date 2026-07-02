import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson1_5/di/injection_container.dart';
import 'package:lesson1_5/domain/entity/product_entity.dart';
import 'package:lesson1_5/ui/bloc/cart/cart_bloc.dart';
import 'package:lesson1_5/ui/bloc/cart/cart_event.dart';
import 'package:lesson1_5/ui/bloc/detail/detail_product_bloc.dart';
import 'package:lesson1_5/ui/bloc/detail/detail_product_event.dart';
import 'package:lesson1_5/ui/bloc/detail/detail_state_product.dart';

class DetailPageProducts extends StatelessWidget {
  final int productId;
  const DetailPageProducts({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<DetailProductBloc>()..add(LoadDetailProduct(productId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Подробнее о товаре'),
        ),
        body: BlocBuilder<DetailProductBloc, DetailProductState>(
          builder: (context, state) {
            if (state is DetailProductLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is DetailProductError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(state.message, textAlign: TextAlign.center),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        context
                            .read<DetailProductBloc>()
                            .add(RefreshDetailProduct(productId));
                      },
                      child: const Text('Повторить загрузку'),
                    ),
                  ],
                ),
              );
            }
            if (state is DetailProductLoaded) {
              final product = state.data.first;
              return RefreshIndicator(
                onRefresh: () async => context
                    .read<DetailProductBloc>()
                    .add(RefreshDetailProduct(productId)),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        color: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Image.network(
                          product.image,
                          height: 300,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.title,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Text(
                                  '\$${product.price.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                                const Spacer(),
                                Chip(
                                  label: Text(
                                    product.category,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  backgroundColor: Colors.grey.shade100,
                                ),
                              ],
                            ),
                            const Divider(height: 32),
                            const Text(
                              'Описание',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              product.desc,
                              style: const TextStyle(
                                fontSize: 14,
                                height: 1.6,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 32),
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: FilledButton.icon(
                                onPressed: () {
                                  sl<CartBloc>().add(
                                    AddCartEvent(
                                      ProductEntity(
                                        id: product.id,
                                        title: product.title,
                                        price: product.price,
                                        desc: product.desc,
                                        category: product.category,
                                        image: product.image,
                                      ),
                                    ),
                                  );
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        '${product.title} добавлен в корзину',
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.shopping_cart),
                                label: const Text(
                                  'Добавить в корзину',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}