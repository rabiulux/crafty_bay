import 'package:crafty_bay/app/urls.dart';
import 'package:crafty_bay/core/services/network_caller.dart';
import 'package:flutter/foundation.dart';

import '../../../../app/network_caller_setup.dart';
import '../../data/models/product_model.dart';

class ProductListProvider extends ChangeNotifier {
  int _pageSize = 30;
  int _currentPageNo = 0;
  int? _lastPage;

  List<ProductModel> _products = [];

  bool _getProductListInProgress = false;
  bool _loadMoreProductListInProgress = false;
 
  bool _getInitialProductsInProgress = false;

  bool get getInitialProductsInProgress => _getInitialProductsInProgress;

  bool get getProductListInProgress => _getProductListInProgress;

  bool get loadMoreProductListInProgress => _loadMoreProductListInProgress;

  List<ProductModel> get products => _products;

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<bool> getProducts(String categoryId) async {
    bool isSuccess = false;
    if (_lastPage != null && _currentPageNo >= _lastPage!) {
      return false;
    }
    _currentPageNo++;
    if (_initialLoading) {
      _getInitialProductsInProgress = true;
    } else {
      _loadMoreProductListInProgress = true;
    }
    notifyListeners();

    final NetworkResponse response = await getNetworkCaller().getRequest(
      Urls.productListUrl(_currentPageNo, _pageSize, categoryId),
    );

    if (response.isSuccess) {
      _lastPage = response.body['data']['last_page'] ?? _lastPage;
      List<ProductModel> productList = [];
      for (Map<String, dynamic> category in response.body['data']['results']) {
        productList.add(ProductModel.fromJson(category));
      }
      _products.addAll(productList);
      isSuccess = true;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
    }

    if (_initialLoading) {
      _getInitialProductsInProgress = false;
    } else {
      _loadMoreProductListInProgress = false;
    }
    notifyListeners();

    return isSuccess;
  }

  bool get _initialLoading {
    return _currentPageNo == 0;
  }

  bool get isLoading {
    return _getInitialProductsInProgress || _loadMoreProductListInProgress;
  }
}
