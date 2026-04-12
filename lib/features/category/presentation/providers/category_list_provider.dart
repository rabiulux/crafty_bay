import 'package:crafty_bay/app/urls.dart';
import 'package:crafty_bay/core/services/network_caller.dart';
import 'package:crafty_bay/features/category/data/models/category_model.dart';
import 'package:flutter/foundation.dart';

import '../../../../app/network_caller_setup.dart';

class CategoryListProvider extends ChangeNotifier {
  int _pageSize = 30;
  int _currentPageNo = 0;
  int? _lastPage;

  List<CategoryModel> _categories = [];

  bool _getCategoryListInProgress = false;
  bool _loadMoreCategoryListInProgress = false;

  bool _getInitialCategoriesInProgress = false;

  bool get getInitialCategoriesInProgress => _getInitialCategoriesInProgress;

  bool get getCategoryListInProgress => _getCategoryListInProgress;

  bool get loadMoreCategoryListInProgress => _loadMoreCategoryListInProgress;

  List<CategoryModel> get categories => _categories;

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<bool> getCategories() async {
    bool isSuccess = false;
    if (_lastPage != null && _currentPageNo >= _lastPage!) {
      return false;
    }
    _currentPageNo++;
    if (_initialLoading) {
      _getInitialCategoriesInProgress = true;
    } else {
      _loadMoreCategoryListInProgress = true;
    }
    notifyListeners();

    final NetworkResponse response = await getNetworkCaller().getRequest(
      Urls.categoryListUrl(_currentPageNo, _pageSize),
    );

    if (response.isSuccess) {
      _lastPage = response.body['data']['last_page'] ?? _lastPage;
      List<CategoryModel> categoryList = [];
      for (Map<String, dynamic> category in response.body['data']['results']) {
        categoryList.add(CategoryModel.fromJson(category));
      }
      _categories.addAll(categoryList);
      isSuccess = true;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
    }

    if (_initialLoading) {
      _getInitialCategoriesInProgress = false;
    } else {
      _loadMoreCategoryListInProgress = false;
    }
    notifyListeners();

    return isSuccess;
  }

  bool get _initialLoading {
    return _currentPageNo == 0;
  }

  bool get isLoading {
    return _getInitialCategoriesInProgress ||
        _getCategoryListInProgress ||
        _loadMoreCategoryListInProgress;
  }
}
