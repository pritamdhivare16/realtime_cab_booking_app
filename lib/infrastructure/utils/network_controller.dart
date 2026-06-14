import 'dart:ui';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NetworkController extends GetxController {
  final Connectivity _connectivity = Connectivity();
  RxBool hasConnection = true.obs;

  @override
  void onInit() {
    super.onInit();
    _connectivity.onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) {
      _updateConnectionStatus(
        results.isNotEmpty ? results.first : ConnectivityResult.none,
      );
    });
    _checkInitialConnection();
  }

  Future<void> _checkInitialConnection() async {
    final results = await _connectivity.checkConnectivity();
    _updateConnectionStatus(
      results.isNotEmpty ? results.first : ConnectivityResult.none,
    );
  }

  void _updateConnectionStatus(ConnectivityResult result) {
    bool connected = result != ConnectivityResult.none;

    if (hasConnection.value != connected) {
      hasConnection.value = connected;

      if (!connected) {
        // Show persistent "No Internet" dialog
        if (!Get.isDialogOpen!) {
          Get.dialog(
            WillPopScope(
              onWillPop: () async => false,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Dialog(
                  backgroundColor: Colors.red.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.wifi_off, color: Colors.white, size: 48),
                        const SizedBox(height: 16),
                        Text(
                          'No Internet',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Please check your internet connection.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            barrierDismissible: false,
          );
        }
      } else {
        // Close "No Internet" dialog if open
        if (Get.isDialogOpen!) {
          Get.back();
        }

        // Show "Internet Restored" dialog briefly
        Get.dialog(
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Dialog(
              backgroundColor: Colors.green.shade600,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.wifi, color: Colors.white, size: 48),
                    const SizedBox(height: 16),
                    Text(
                      'Internet Restored',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your internet connection is back.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ),
          barrierDismissible: true,
        );

        // Automatically close "Internet Restored" dialog after 3 seconds
        Future.delayed(const Duration(seconds: 3), () {
          if (Get.isDialogOpen!) Get.back();
        });
      }
    }
  }

  @override
  void onClose() {
    Get.closeAllSnackbars(); // Clean up snackbars when controller is closed
    super.onClose();
  }
}
