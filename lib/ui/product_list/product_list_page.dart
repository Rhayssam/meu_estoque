import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meu_estoque/ui/core/widgets/app_bar/app_bar_back_button.dart';
import 'package:meu_estoque/ui/core/widgets/app_bar/custom_sliver_app_bar.dart';
import 'package:meu_estoque/ui/core/widgets/buttons/custom_button.dart';
import 'package:meu_estoque/ui/core/widgets/fab/animated_scroll_fab.dart';
import 'package:meu_estoque/ui/product_list/viemodel/product_list_controller.dart';
import 'package:meu_estoque/ui/product_list/widgets/empty_product_list_card.dart';
import 'package:meu_estoque/ui/product_list/widgets/product_card.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});
  ProductListController get _controller => Get.find<ProductListController>();

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      floatingActionButton: AnimatedScrollFab(
        icon: Icons.add,
        label: 'Cadastrar produto',
        backgroundColor: theme.colorScheme.onSurface,
        iconColor: theme.colorScheme.surface,
        textColor: theme.colorScheme.surface,
        scrollController: _controller.fabScrollController,
        onPressed: (_) {
          _controller.goToProductAddPage();
        },
      ),
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar.primary(
            title: Text('Produtos'),
            leading: AppBarBackButton(onPressed: Get.back),
          ),
          // SliverPadding(
          //   padding: const EdgeInsets.all(20),
          //   sliver: SliverToBoxAdapter(
          //     child: EmptyProducListCard(theme: theme),
          //   ),
          // ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                CustomButton.primary(
                  onPressed: () {},
                  label: Text('Todos os produtos'),
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.all(20),
            sliver: SliverToBoxAdapter(
              child: Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.secondary,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      offset: Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: ListTile(
                  title: Text('Action Exemplo'),
                ),
              ),
            ),
          ),
          // SliverPadding(
          //   padding: const EdgeInsets.symmetric(horizontal: 20),
          //   sliver: SliverList.separated(
          //     itemCount: 7,
          //     separatorBuilder: (_, _) => const SizedBox(height: 20),
          //     itemBuilder: (context, index) {
          //       return ProductCard();
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }
}
