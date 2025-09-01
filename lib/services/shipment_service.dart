import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:e_driver/models/enum.dart';
import 'package:e_driver/models/history.dart';
import 'package:e_driver/models/images.dart';
import 'package:e_driver/models/order_items.dart';
import 'package:e_driver/models/shpment.dart';
import 'package:e_driver/screens/history.dart';
import 'package:e_driver/services/common_service.dart';
import 'package:e_driver/services/loading_service.dart';
import 'package:e_driver/services/shared_preferances_service.dart';
import 'package:e_driver/settings/config.dart';
import 'package:e_driver/widgets/sql_helper.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';


class ShipmentService {
  Future<bool> getShipmentInfo() async {
    LoadingService().showLoading();
    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request = http.MultipartRequest(
          'POST', uri.replace(path: 'api/getShipmentInfo'));
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<Shipment?> getCurrentShipmentInfo({loading = true}) async {
    if (loading) {
      LoadingService().showLoading();
    }

    var uri = await SharedPreferances().getApiBase();
    var headers = await CommonService().getHeaders();

    var request =
        http.MultipartRequest('GET', uri.replace(path: 'api/currentShipment'));
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    var str = await response.stream.bytesToString();
    var resJson = json.decode(str);
    if (loading) {
      LoadingService().stopLoading();
    }

    if (resJson['status_code'] == 200) {
      return Shipment.fromJson(resJson);
    } else {
      LoadingService().showToast(msg: resJson['message']);
      return null;
    }
  }

  Future<Shipment?> getProcessedShipmentInfo({loading = true}) async {

    var res = await ShipmentService().getCurrentShipmentInfo(loading: loading);

    for (int i = 0; i < (res?.data?.viaLocations?.length ?? 0); i++) {
      if (res?.data?.viaLocations![i].tmsSvlEntVisited == "No" &&
          res?.data?.viaLocations![i].delivery_priority == 1) {
        res?.data?.viaLocations![i].status = 1.5;
        res?.data?.viaLocations![i].delivery_priority = 0;
      } else if (res?.data?.viaLocations![i].tmsSvlEntVisited == "No") {
        res?.data?.viaLocations![i].status = 1.5;
        res?.data?.viaLocations![i].delivery_priority = 9998;
      } else if (isIn(res?.data?.viaLocations![i].tmsSvlEntActualDatetimeIn)) {
        res?.data?.viaLocations![i].status = 1;
      } else if (isBothCompleted(
          res?.data?.viaLocations![i].tmsSvlEntActualDatetimeOut)) {
        res?.data?.viaLocations![i].status = 2;
        res?.data?.viaLocations![i].delivery_priority = 9999;
      } else {
        res?.data?.viaLocations![i].status = 0;
      }

      if (i == 0) {
        res?.data?.viaLocations![i].from = res.data?.main?.startLocation;
      } else {
        res?.data?.viaLocations![i].from =
            res.data?.viaLocations![i - 1].tmsSvlEntLocName;
      }
    }

    res?.data?.viaLocations?.sort((v1, v2) => v1.status! > v2.status! ? 1 : 0);
    res?.data?.viaLocations?.sort(
        (v1, v2) => v1.delivery_priority! > v2.delivery_priority! ? 1 : 0);

    return res;
  }

  bool isIn(time) {
    return time == null || time == "N/A";
  }

  bool isBothCompleted(time) {
    return time != null && time != "N/A";
  }

  Future<bool> shipmentStartEnd(shipmentId, isStart) async {
    LoadingService().showLoading(
        txt: isStart ? 'Shipment Starting...' : 'Shipment Ending...');
    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request = http.MultipartRequest(
          'POST', uri.replace(path: 'api/shipmentStartEnd'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'ShipmentId': shipmentId,
        'tms_shp_status': isStart ? 'ONG' : 'CMT'
      });

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<bool> prioritize(shipmentId, List priority_list) async {
    LoadingService().showLoading(txt: 'Please Wait...');
    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      final json = jsonEncode(
          {"tms_shp_id": shipmentId, "priority_list": priority_list});
      final response = await http.post(
          uri.replace(path: 'api/updateDeliveryPriority'),
          headers: headers,
          body: json);

      LoadingService().stopLoading();
      if (response.statusCode == 200) {
        print(priority_list);
        return true;
      } else {
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  //live tracking..................
  //
  // Future<bool> liveTracking(shipmentId, List priority_list) async {
  //   LoadingService().showLoading(txt: 'Please Wait...');
  //   var uri = await SharedPreferances().getApiBase();
  //   var headers = await CommonService().getHeaders();
  //
  //   final json =
  //   jsonEncode({"tms_shp_id": shipmentId, "priority_list": priority_list});
  //   final response = await http.post(
  //       uri.replace(path: 'api/updateDeliveryPriority'),
  //       headers: headers,
  //       body: json);
  //
  //   LoadingService().stopLoading();
  //   if (response.statusCode == 200) {
  //     return true;
  //   } else {
  //     return false;
  //   }
  // }

  getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Location services are disabled.');
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        LoadingService().stopLoading();
        LoadingService().showToast(msg: 'Location permissions are denied');
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      LoadingService().stopLoading();
      LoadingService().showToast(
          msg:
              'Location permissions are permanently denied, we cannot request permissions.');
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<bool> loadingStart(shipmentId) async {
    LoadingService().showLoading();

    try {
      var dateFormat = DateFormat('yyyy-MM-dd HH:mm');

      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request =
          http.MultipartRequest('POST', uri.replace(path: 'api/loadingStart'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'tms_shp_id': shipmentId,
        'loading_start_datetime': dateFormat.format(DateTime.now()),
      });

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<bool> loadingEnd(shipmentId) async {
    LoadingService().showLoading();
    try {
      var dateFormat = DateFormat('yyyy-MM-dd HH:mm');

      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request =
          http.MultipartRequest('POST', uri.replace(path: 'api/loadingEnd'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'tms_shp_id': shipmentId,
        'loading_end_datetime': dateFormat.format(DateTime.now()),
      });

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<bool> unloadingStart(shipmentId, tms_shp_delivery_loc) async {
    LoadingService().showLoading();

    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();
      var dateFormat = DateFormat('yyyy-MM-dd HH:mm');

      var request = http.MultipartRequest(
          'POST', uri.replace(path: 'api/unloadingStart'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'tms_shp_id': shipmentId,
        'delivery_loc_id': tms_shp_delivery_loc,
        'unloading_start_datetime': dateFormat.format(DateTime.now()),
      });

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<bool> unloadingEnd(shipmentId, tms_shp_delivery_loc) async {
    LoadingService().showLoading();
    try {
      var dateFormat = DateFormat('yyyy-MM-dd HH:mm');

      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request =
          http.MultipartRequest('POST', uri.replace(path: 'api/unloadingEnd'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'tms_shp_id': shipmentId,
        'delivery_loc_id': tms_shp_delivery_loc,
        'unloading_end_datetime': dateFormat.format(DateTime.now()),
      });

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<bool> shipmentLocationInOut(shipmentId, tms_shp_delivery_loc, isIn,
      {qr = ''}) async {
    LoadingService()
        .showLoading(txt: isIn ? 'Location In..' : 'Location Out...');
    try {
      var dateFormat = DateFormat('yyyy-MM-dd HH:mm');
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      Position position = await getCurrentLocation();

      var request = http.MultipartRequest(
          'POST', uri.replace(path: 'api/shipmentLocationInOut'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'ShipmentId': shipmentId,
        'tms_shp_delivery_loc': tms_shp_delivery_loc,
        'in_out_status': isIn ? 'IN' : 'OUT',
        'loc_lat': position.latitude.toString(),
        'loc_long': position.longitude.toString(),
        'in_out_time': dateFormat.format(DateTime.now()),
        'qr_code': qr
      });

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);

        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<OrderItems?> orderItems(shipmentId, {loading = true}) async {
    if (loading) {
      LoadingService().showLoading();
    }
    var uri = await SharedPreferances().getApiBase();
    var headers = await CommonService().getHeaders();

    var request =
        http.MultipartRequest('POST', uri.replace(path: 'api/orderItems'));
    request.headers.addAll(headers);
    request.fields.addAll({'ShipmentId': shipmentId});

    http.StreamedResponse response = await request.send();
    var str = await response.stream.bytesToString();
    var resJson = json.decode(str);
    if (loading) {
      LoadingService().stopLoading();
    }

    if (resJson['status_code'] == 200) {
      return OrderItems.fromJson(resJson);
    } else {
      return null;
    }
  }

  Future<bool> orderItemUpdate(id_order_entry, quantity, reason) async {
    LoadingService().showLoading();
    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request = http.MultipartRequest(
          'POST', uri.replace(path: 'api/orderItemUpdate'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'id_order_entry': id_order_entry,
        'quantity': quantity,
        'reason': reason
      });

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<bool> skipLocation(tms_shp_id, delivery_loc_id, skip_reson) async {
    LoadingService().showLoading();
    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request = http.MultipartRequest(
          'POST', uri.replace(path: 'api/skipLocationVisiting'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'tms_shp_id': tms_shp_id,
        'delivery_loc_id': delivery_loc_id,
        'skip_reson': skip_reson
      });

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<bool> orderImageUpload(
      shipmentId, orderId, XFile image, locCode, id_order_entry) async {
    LoadingService().showLoading();
    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request = http.MultipartRequest(
          'POST', uri.replace(path: 'api/orderImageUpload'));
      request.headers.addAll(headers);
      request.files
          .add(await http.MultipartFile.fromPath('order_images[]', image.path));
      request.fields.addAll({
        'ShipmentId': shipmentId,
        'order_id': orderId,
        // 'order_images': images,
        'loc_code': locCode,
        'id_order_entry': id_order_entry
      });

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future orderImageload(shipmentId, locCode, id_order_entry) async {
    LoadingService().showLoading();
    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request = http.MultipartRequest(
          'POST', uri.replace(path: 'api/orderImageLoad'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'shipment_id': shipmentId,
        'loc_code': locCode,
        'id_order_entry': id_order_entry
      });

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        // LoadingService().showToast(msg: resJson['message']);
        return ImageClass.fromJson(resJson);
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<bool> orderImageDelete(order_image_id) async {
    LoadingService().showLoading();
    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request = http.MultipartRequest(
          'POST', uri.replace(path: 'api/orderImageDelete'));
      request.headers.addAll(headers);
      request.fields.addAll({'order_image_id': order_image_id});

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<bool> savesignature(shipment_id, location_id, signature_image) async {
    LoadingService().showLoading();
    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();
      Position position = await getCurrentLocation();

      var request =
          http.MultipartRequest('POST', uri.replace(path: 'api/saveSignature'));
      request.files.add(await http.MultipartFile.fromBytes(
          'signature_image', signature_image,
          filename: 'sign.png'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'shipment_id': shipment_id,
        'ShipmentId': shipment_id,
        'location_id': location_id,
        'sig_lon': position.longitude.toString(),
        'sig_lat': position.latitude.toString()
      });
      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();
      if (resJson['status_code'] == 200) {
        LoadingService().showToast(msg: resJson['message']);
        return true;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  Future<bool> getQrCodeAvailability() async {
    LoadingService().showLoading();

    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request = http.MultipartRequest(
          'GET', uri.replace(path: 'api/getQrCodeAvailability'));
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        if (resJson['message']['qr_code_status'] == '1') {
          return true;
        }
        return false;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return false;
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  getHistory(datesSub) async {
    LoadingService().showLoading();
    try {
      var dateFormat = DateFormat('yyyy-MM-dd');
      var end = dateFormat.format(DateTime.now());
      var start =
          dateFormat.format(DateTime.now().subtract(Duration(days: datesSub)));

      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request =
          http.MultipartRequest('POST', uri.replace(path: 'api/jobHistory'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'start_date': start,
        'end_date': end,
      });

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        return resJson['shipments'].map((d) => History.fromJson(d)).toList();
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return [];
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }

  getPending() async {
    LoadingService().showLoading();

    try {
      var uri = await SharedPreferances().getApiBase();
      var headers = await CommonService().getHeaders();

      var request =
          http.MultipartRequest('GET', uri.replace(path: 'api/jobPending'));
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      var str = await response.stream.bytesToString();
      var resJson = json.decode(str);
      LoadingService().stopLoading();

      if (resJson['status_code'] == 200) {
        // return resJson['shipments'].map((d) => History.fromJson(d)).toList();
        var resArr = [];
        resJson['shipments'].keys.forEach((key) {
          resArr.add(History.fromJson(resJson['shipments'][key]));
        });

        return resArr;
      } else {
        LoadingService().showToast(msg: resJson['message']);
        return [];
      }
    } on TimeoutException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Request timeout...');
      return false;
    } on SocketException catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Please check your connection...');
      return false;
    }
    // catch (e) {
    //   LoadingService().stopLoading();
    //   LoadingService().showToast(msg: 'Please check your domain name.');
    //   return false;
    // }
  }
}
