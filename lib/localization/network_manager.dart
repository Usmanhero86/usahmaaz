import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../common/widget/loaders/loaders.dart';

class NetworkManager extends GetxController{
  static NetworkManager get instance => Get.find();


  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  final Rx<ConnectivityResult>  _connectionStatus = ConnectivityResult.none.obs;

  @override
  void onInit() {
    super.onInit();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  /// Initialize the network manager and set up a stream to continually check the connection status
  Future<void> _updateConnectionStatus(List<ConnectivityResult> results) async {
    // Usually take the first result in the list
    final result = results.isNotEmpty ? results.first : ConnectivityResult.none;

    _connectionStatus.value = result;

    if (result == ConnectivityResult.none) {
      Loaders.warningSnackBar(title: "No Internet Connection");
    }
  }

// Check the internet connection status
// Return true if connected, false otherwise
Future<bool> isConnected()async{
    try{
      final result = await _connectivity.checkConnectivity();
      if(result == ConnectivityResult.none){
        return false;
      } else{
        return true;
      }
    } on PlatformException catch(_){
      return false;
    }
}
@override
  void onClose(){
    super.onClose();
    _connectivitySubscription.cancel();
}
}