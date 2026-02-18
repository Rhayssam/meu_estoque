import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:meu_estoque/ui/core/widgets/app_bar/app_bar_back_button.dart';
import 'package:meu_estoque/ui/core/widgets/app_bar/custom_sliver_app_bar.dart';
import 'viewmodel/product_add_controller.dart';

class ProductAddPage extends GetView<ProductAddController> {
  const ProductAddPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar.primary(
            title: Text('Adicionar Produto'),
            leading: AppBarBackButton(onPressed: Get.back),
          ),
          SliverPadding(
            padding: EdgeInsetsGeometry.all(20),
            sliver: SliverToBoxAdapter(
              child: Column(
                spacing: 15,
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      label: Text('Nome do Produto'),
                    ),
                  ),
                  TextFormField(
                    decoration: InputDecoration(label: Text('Preço')),
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      label: Text('Descrição'),
                    ),
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      label: Text('Código ou SKU'),
                    ),
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      label: Text('Categoria'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
