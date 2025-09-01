import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:e_driver/services/common_service.dart';
import 'package:e_driver/services/loading_service.dart';
import 'package:e_driver/services/shared_preferances_service.dart';
import 'package:e_driver/settings/config.dart';
import 'package:http/http.dart' as http;

class AuthService {
  isLogged() async {
    var token = await SharedPreferances().getToken();
    return token != null;
  }

  // Future<bool> signin(username) async {
  //   LoadingService().showLoading();
  //
  //   try {
  //     var uri = await SharedPreferances().getApiBase();
  //     var deviceId = await CommonService().getDeviceId();
  //
  //     var request =
  //         http.MultipartRequest('POST', uri.replace(path: 'api/signin'));
  //     request.fields.addAll({'username': username, 'mac_id': deviceId});
  //
  //     http.StreamedResponse response = await request.send();
  //     var str = await response.stream.bytesToString();
  //     var resJson = json.decode(str);
  //     LoadingService().stopLoading();
  //
  //     if (resJson['status_code'] == 200) {
  //       LoadingService().showToast(msg: resJson['message']);
  //       return true;
  //     } else {
  //       LoadingService().showToast(msg: resJson['message']);
  //       return false;
  //     }
  //   } on TimeoutException catch (e) {
  //     LoadingService().stopLoading();
  //     LoadingService().showToast(msg: 'Please check your connection.');
  //     return false;
  //   } catch (e) {
  //     LoadingService().stopLoading();
  //     LoadingService().showToast(msg: e.toString());
  //     return false;
  //   }
  // }

  Future<bool> otpVerification(otp) async {
    LoadingService().showLoading();
    var uri = await SharedPreferances().getApiBase();
    var deviceId = await CommonService().getDeviceId();

    var request =
        http.MultipartRequest('POST', uri.replace(path: 'api/otpVerification'));
    request.fields.addAll({'otp': otp, 'mac_id': deviceId!});

    http.StreamedResponse response = await request.send();
    var str = await response.stream.bytesToString();
    var resJson = json.decode(str);
    LoadingService().stopLoading();

    if (resJson['status_code'] == 200) {
      SharedPreferances().addString(Config.token, resJson['access_token']);
      SharedPreferances().addString(Config.user, jsonEncode(resJson['driver']));
      return true;
    } else {
      LoadingService().showToast(msg: resJson['message']);
      return false;
    }
  }

  Future<bool> signinwithPassword(username, password) async {
    LoadingService().showLoading();
    try {
      var uri = await SharedPreferances().getApiBase();
      var deviceId = await CommonService().getDeviceId();

      var request =
          http.MultipartRequest('POST', uri.replace(path: 'api/mLogin'));
      request.fields.addAll(
          {'username': username, 'password': password, 'mac_id': deviceId!});

     // print(deviceId);


      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();
      if (resJson['status_code'] == 200) {
        SharedPreferances().addString(Config.token, resJson['access_token']);
        SharedPreferances()
            .addString(Config.user, jsonEncode(resJson['driver']));
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout.');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      //  print(e.osError!.errorCode);
      if (e.osError!.errorCode == 7) {
        LoadingService().showToast(msg: 'Check your connection or URL.');
        // print(e);
      } else {
        LoadingService().showToast(msg: 'Please check your domain name.');
        print(e);
      }
      return false;
    } catch (e) {
      LoadingService().stopLoading();
       print(e);
      LoadingService().showToast(msg: 'Field Cannot be empty');
      return false;
    }
  }

  Future<bool> signOut() async {
    LoadingService().showLoading();
    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request =
          http.MultipartRequest('GET', uri.replace(path: 'api/signOut'));
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout.');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection.');
      return false;
    } catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your domain name.');
      return false;
    }
  }
}
