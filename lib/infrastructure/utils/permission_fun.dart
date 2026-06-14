import 'dart:async';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

getLocationServicePermissionStatus() async {
  return await Permission.location.serviceStatus.isEnabled;
}

requestLocationPermission() async {
  Map<Permission, PermissionStatus> permissionMap = await [Permission.location].request();
  if (permissionMap[Permission.location] == PermissionStatus.denied ||
      permissionMap[Permission.locationWhenInUse] == PermissionStatus.denied ||
      permissionMap[Permission.locationAlways] == PermissionStatus.denied) {
    return 0;
  } else if (permissionMap[Permission.location] == PermissionStatus.permanentlyDenied ||
      permissionMap[Permission.locationWhenInUse] == PermissionStatus.permanentlyDenied ||
      permissionMap[Permission.locationAlways] == PermissionStatus.permanentlyDenied) {
    return -1;
  } else {
    return 1;
  }
}

requestNotificationPermission() async {
  PermissionStatus permissionStatus = await Permission.notification.request();
  if(permissionStatus.isDenied){
    return 0;
  }
  else if(permissionStatus.isPermanentlyDenied){
    return -1;
  }
  else{
    return 1;
  }
}

requestStoragePermission() async {
  if(GetPlatform.isIOS){
    PermissionStatus permissionStatus = await Permission.storage.request();
    if(permissionStatus.isDenied){
      return 0;
    }
    else if(permissionStatus.isPermanentlyDenied){
      return -1;
    }
    else{
      return 1;
    }
  }

  else{
    final DeviceInfoPlugin info = DeviceInfoPlugin();
    final AndroidDeviceInfo androidInfo = await info.androidInfo;
    final int androidVersion = int.parse(androidInfo.version.release);
    if (androidVersion >= 13) {
      final request = await [
        Permission.videos,
        Permission.photos,
      ].request();

      if(request.values.first.isDenied){
        return 0;
      }
      else if(request.values.first.isPermanentlyDenied){
        return -1;
      }
      else{
        return 1;
      }
    }else{
      PermissionStatus permissionStatus = await Permission.storage.request();
      if(permissionStatus.isDenied){
        return 0;
      }
      else if(permissionStatus.isPermanentlyDenied){
        return -1;
      }
      else{
        return 1;
      }
    }
  }
}

Future<int> requestContactPermission() async {
  PermissionStatus permissionStatus = await Permission.contacts.request();
  if (permissionStatus.isDenied) {
    if (await Permission.contacts.shouldShowRequestRationale) {
      return 0;
    }
    return -1;
  } else if (permissionStatus.isPermanentlyDenied) {
    return -1;
  } else if (permissionStatus.isGranted) {
    return 1;
  } else {
    return -1;
  }
}

Future funOpenAppSettings() async {
  return await openAppSettings();
}