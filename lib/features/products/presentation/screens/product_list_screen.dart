import 'package:crafty_bay/features/products/presentation/providers/product_list_provider.dart';
import 'package:crafty_bay/features/shared/presentation/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../category/data/models/category_model.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key, required this.category});

  final CategoryModel category;
  static const String name = '/product-list';

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ScrollController _scrollController = ScrollController();
  final ProductListProvider _productListProvider = ProductListProvider();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      _productListProvider.getProducts(widget.category.id);
      _scrollController.addListener(_loadMoreProducts);
    });
  }

  void _loadMoreProducts(){
    // if(_productListProvider.loadMoreProductListInProgress || _productListProvider.getInitialProductsInProgress){
    //   return;
    // }
    // if(_scrollController.position.extentAfter < 300){
    //   _productListProvider.getProducts(widget.category.id);
    // }
    if(context.read<ProductListProvider>().isLoading){
      return;
    }

    if(_scrollController.position.extentAfter < 300){
      context.read<ProductListProvider>().getProducts(widget.category.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _productListProvider,
      child: Scaffold(
        appBar: AppBar(title: Text(widget.category.title)),
        body: Consumer<ProductListProvider>(

          builder: (context, _, _) {
            if(_productListProvider.getProductListInProgress){
              return const Center(child: CircularProgressIndicator());
            }
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Expanded(
                    child: GridView.builder(
                      controller: _scrollController,
                      itemCount: _productListProvider.products.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 4,
                      ),
                      itemBuilder: (context, index) {
                        return FittedBox(child: ProductCard(productModel: _productListProvider.products[index],));
                      },
                    ),
                  ),
                  if(_productListProvider.loadMoreProductListInProgress)
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: LinearProgressIndicator(),
                    ),
                ],
              ),
            );
          }
        ),
      ),
    );
  }
}
