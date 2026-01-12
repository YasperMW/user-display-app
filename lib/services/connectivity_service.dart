import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';

class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._internal();
  ConnectivityService._internal();

  factory ConnectivityService() => _instance;

  final StreamController<ConnectivityResult> _connectivityController = 
      StreamController<ConnectivityResult>.broadcast();
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;
  ConnectivityResult _currentStatus = ConnectivityResult.none;

  Stream<ConnectivityResult> get connectivityStream => _connectivityController.stream;

  ConnectivityResult get currentStatus => _currentStatus;

  bool get isOffline => _currentStatus == ConnectivityResult.none;

  void initialize() {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((result) {
      _currentStatus = result;
      _connectivityController.add(result);
    });
  }

  void dispose() {
    _connectivitySubscription?.cancel();
    _connectivityController.close();
  }
}
