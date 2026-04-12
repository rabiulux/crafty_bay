import 'package:crafty_bay/app/urls.dart';
import 'package:crafty_bay/core/services/network_caller.dart';
import 'package:crafty_bay/features/cart/data/models/cart_item_model.dart';
import 'package:flutter/foundation.dart';

import '../../../../app/network_caller_setup.dart';
import '../../../products/data/models/product_model.dart';

class CartListProvider extends ChangeNotifier {
  int _pageSize = 30;
  int _currentPageNo = 0;
  int? _lastPage;

  List<CartItemModel> _cartItems = [];

  bool _getCartListInProgress = false;

  bool get getCartListInProgress => _getCartListInProgress;

  List<CartItemModel> get cartItems => _cartItems;

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<bool> getCartList() async {
    bool isSuccess = false;
    _getCartListInProgress = true;
    notifyListeners();

    final NetworkResponse response = await getNetworkCaller().getRequest(
      Urls.getCartListUrl,
    );

    if (response.isSuccess) {
      List<CartItemModel> cartList = [];
      for (Map<String, dynamic> product in response.body['data']['results']) {
        cartList.add(CartItemModel.fromJson(product));
      }
      _cartItems.addAll(cartList);
      isSuccess = true;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
    }

    _getCartListInProgress = false;
    notifyListeners();

    return isSuccess;
  }

  int get totalCartItems => _cartItems.length;

  bool get _initialLoading {
    return _currentPageNo == 0;
  }

  // bool get isLoading {
  //   return _getInitialCartInProgress || _loadMoreCartListInProgress;
  // }
}
