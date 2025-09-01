import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:e_driver/services/shared_preferances_service.dart';

class CommonService {
  Future<String?> getDeviceId() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    try {
      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        String deviceId = androidInfo.id;
        print('Device ID (Android): $deviceId');
        return deviceId; // Return the device ID as a String
      }
    } catch (e) {
      print('Error retrieving device information: $e');
    }
    return null; // Return null if the device ID couldn't be retrieved
  }
  getHeaders() async {
    return {
      'mac_id': '${await getDeviceId()}',
      'token': '${await SharedPreferances().getToken()}'
    };
  }
}
