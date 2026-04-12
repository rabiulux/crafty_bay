import 'package:crafty_bay/app/network_caller_setup.dart';
import 'package:crafty_bay/app/urls.dart';
import 'package:crafty_bay/core/services/network_caller.dart';
import 'package:flutter/foundation.dart';

import '../../data/models/slider_model.dart';

class HomeSliderProvider extends ChangeNotifier {
  bool _getHomeSliderInProgress = false;

  List<SliderModel> _homeSliders = [];

  bool get getHomeSliderInProgress => _getHomeSliderInProgress;

  List<SliderModel> get homeSliders => _homeSliders;

  String? _errorMessage = '';

  String? get errorMessage => _errorMessage;

  Future<bool> getHomeSliders() async {
    _getHomeSliderInProgress = true;
    bool isSuccess = false;
    notifyListeners();

    final NetworkResponse response = await getNetworkCaller().getRequest(
      Urls.homeSliderUrl,
    );

    if(response.isSuccess){
      List<SliderModel> sliders = [];
      for(Map<String, dynamic> slider in response.body['data']['results']){
        sliders.add(SliderModel.fromJson(slider));
      }
      _homeSliders = sliders;
      _errorMessage = null;
      isSuccess = true;
    }else{
      _errorMessage = response.errorMessage;
    }

    _getHomeSliderInProgress = false;
    notifyListeners();
    return isSuccess;
  }
}
