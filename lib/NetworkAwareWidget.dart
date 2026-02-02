import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class NetworkAwareWidget extends StatefulWidget {
  final Widget child;
  const NetworkAwareWidget({super.key, required this.child});

  @override
  State<NetworkAwareWidget> createState() => _NetworkAwareWidgetState();
}

class _NetworkAwareWidgetState extends State<NetworkAwareWidget> {

  late StreamSubscription<List<ConnectivityResult>> _subscription;
  bool _dialogShow = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _subscription = Connectivity().onConnectivityChanged.listen((result){
      final hasConnection = result[0] != ConnectivityResult.none;
      print(result);
      print(hasConnection);

      if(!hasConnection && !_dialogShow){
        _showNoInternetDialog();
      }
      else if(hasConnection && _dialogShow){
        Navigator.of(context, rootNavigator:true).pop();
        _dialogShow = false;
      }
    });
  }

  void _showNoInternetDialog(){
    _dialogShow = true;
    showDialog(
      context: context,
      barrierDismissible: false, 
      builder: (_) => AlertDialog(title: Text("No Internet"), content: Text("Please check your internet connection"),));
  }
  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}