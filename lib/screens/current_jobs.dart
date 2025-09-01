
import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:e_driver/models/shpment.dart';
import 'package:e_driver/screens/cuurent_job_items.screen.dart';
import 'package:e_driver/screens/epod_view/epod_view.dart';
import 'package:e_driver/services/loading_service.dart';
import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/services/shared_preferances_service.dart';
import 'package:e_driver/services/shipment_service.dart';
import 'package:e_driver/settings/constants.dart';
import 'package:e_driver/shared_widgets/alert_views/location_status_change_alert.dart';
import 'package:e_driver/shared_widgets/alert_views/shipment_status_change_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import '../widgets/sql_helper.dart';
import 'package:location/location.dart' as loc;

class CurrentJobs extends StatefulWidget {
  Function callback;

  CurrentJobs({required this.callback});

  @override
  State<CurrentJobs> createState() => _CurrentJobsState();
}

class _CurrentJobsState extends State<CurrentJobs> {
  Shipment? shipment;
  bool isQrAvailable = false;

  // double? latitude;
  // double? longitude;
  final loc.Location location = loc.Location();
  StreamSubscription<loc.LocationData>? _locationSubscription;

  @override
  void initState() {
    getData(loading: true);
    getQrCodeAvailability();
    _refreshJournals();
        _requestPermission();
   // location.changeSettings(interval: 1000, accuracy: loc.LocationAccuracy.high);
    location.enableBackgroundMode(enable: true);
    initPlatformState();


    super.initState();
  }
  String? _deviceId;

  Future<String?> initPlatformState() async {
    String? deviceId;
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    try {
      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        _deviceId = androidInfo.id;
        print('Device ID (Android): $_deviceId');
      }
    } catch (e) {
      print('Error retrieving device information: $e');
    }
    return null;
  }

  Future<void> _addItem() async {
    shipment?.data?.viaLocations?.forEach((element) async {
      await SQLHelper.createItem(
          element.tmsShpId.toString(), element.tmsSvlEntLocName.toString(),
          element.tmsLocId.toString());

      // print(element);
    });
    // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //   content: Text('Offline Data Saved'),));
    // await SQLHelper.createItem(
    // )

  }

  List<Map<String, dynamic>> _journals = [];

  void _refreshJournals() async {
    final data = await SQLHelper.getItems();
    setState(() {
      _journals = data;
      // _isLoading = false;
    });
    _offlineDataPass();
    //_showPopup();


  }

  void _offlineDataPass() async {
    var uri = await SharedPreferances().getApiBase();

    var request = uri.replace(path: 'api/getOfflineData');
    var map = <String?, dynamic>{};
    map['data'] = _journals.toString();
    final response = await http.post(
      Uri.parse(request.toString()),
      body: map,
    );
    print(response.body);
    if (response.statusCode == 200) {
      //getData(loading: true);
      print('Yes');
    } else if (response.statusCode == 401) {
      print('No');
    }
  }

  getData({loading = false}) async {
    var res =
    await ShipmentService().getProcessedShipmentInfo(loading: loading);

    setState(() {
      shipment = res;
    });

    if (shipment?.data?.main?.loading_unloading_from_mapp == '1') {
      // if (shipment?.data?.main?.tms_shp_pickup_door_open == null) {
      //   return 'Loading Start';
      //   // loadingStart();
      // } else if (shipment?.data?.main?.tms_shp_pickup_door_close == null) {
      //   // loadingEnd();
      //   return 'Loading End';
      // } else
      if (!isIn(shipment?.data?.viaLocations?[0].tmsSvlEntActualDatetimeIn) &&
          shipment?.data?.viaLocations?[0].tmsSvlEntDoorOpen == null) {
        // unloadingStart();
        return 'Unloading Start';
      } else if (!isIn(
          shipment?.data?.viaLocations?[0].tmsSvlEntActualDatetimeIn) &&
          shipment?.data?.viaLocations?[0].tmsSvlEntDoorClose == null) {
        // unloadingEnd();
        return 'Unloading End';
      }
    }
    // if (shipment?.data?.main?.tms_shp_status == 'ATT') {
    //   _showPopup();
    // }
  }

  loadingStart() {
    if (shipment?.data?.main?.loading_unloading_from_mapp == '1') {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) =>
              AlertDialog(
                content: Container(
                  height: 200,
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () async {
                          var res = await ShipmentService()
                              .loadingStart(shipment?.data?.main?.shipmentId);
                          if (res) {
                            Navigator.of(context).pop();
                            getData();
                          }
                        },
                        child: Container(
                          height: 200,
                          width: 200,
                          decoration: const BoxDecoration(
                              color: Colors.blue, shape: BoxShape.circle),
                          child: const Center(
                            child: Text(
                              'Loading Start',
                              style:
                              TextStyle(color: Colors.white, fontSize: 22),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ));
    }
  }

  loadingEnd() {
    if (shipment?.data?.main?.loading_unloading_from_mapp == '1') {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) =>
              AlertDialog(
                  content: Container(
                    height: 210,
                    child: InkWell(
                      onTap: () async {
                        var res = await ShipmentService()
                            .loadingEnd(shipment?.data?.main?.shipmentId);
                        if (res) {
                          Navigator.of(context).pop();
                          getData();
                        }
                      },
                      child: Container(
                        height: 25,
                        width: 25,
                        decoration: const BoxDecoration(
                            color: Colors.orange, shape: BoxShape.circle),
                        child: const Center(
                          child: Text(
                            'Loading End',
                            style: TextStyle(color: Colors.white, fontSize: 22),
                          ),
                        ),
                      ),
                    ),
                  )));
    }
  }

  unloadingStart() {
    if (shipment?.data?.main?.loading_unloading_from_mapp == '1') {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) =>
              AlertDialog(
                  content: Container(
                    height: 210,
                    child: InkWell(
                      onTap: () async {
                        var res = await ShipmentService().unloadingStart(
                            shipment?.data?.main?.shipmentId,
                            shipment?.data?.viaLocations?[0].tmsLocId ?? '0');
                        if (res) {
                          Navigator.of(context).pop();
                          getData();
                        }
                      },
                      child: Container(
                        height: 25,
                        width: 25,
                        decoration: const BoxDecoration(
                            color: Colors.blue, shape: BoxShape.circle),
                        child: const Center(
                          child: Text(
                            'Unloading Start',
                            style: TextStyle(color: Colors.white, fontSize: 22),
                          ),
                        ),
                      ),
                    ),
                  )));
    }
  }

  unloadingEnd() {
    if (shipment?.data?.main?.loading_unloading_from_mapp == '1') {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) =>
              AlertDialog(
                  content: Container(
                    height: 210,
                    child: InkWell(
                      onTap: () async {
                        var res = await ShipmentService().unloadingEnd(
                            shipment?.data?.main?.shipmentId,
                            shipment?.data?.viaLocations?[0].tmsLocId ?? '0');
                        if (res) {
                          Navigator.of(context).pop();
                          getData();
                        }
                      },
                      child: Container(
                        height: 25,
                        width: 25,
                        decoration: const BoxDecoration(
                            color: Colors.blue, shape: BoxShape.circle),
                        child: const Center(
                          child: Text(
                            'Unloading End',
                            style: TextStyle(color: Colors.white, fontSize: 22),
                          ),
                        ),
                      ),
                    ),
                  )));
    }
  }

  startEnd() {
    var isAllEnd = true;
    shipment?.data?.viaLocations?.forEach((v) {
      if (!isBothCompleted(v.tmsSvlEntActualDatetimeOut) &&
          v.tmsSvlEntVisited == null) {
        isAllEnd = false;
      }
    });

    if (shipment?.data?.main?.startTime == null || isAllEnd) {
      showDialog(
          context: context,
          builder: (BuildContext context) =>
              ShipmentStatusChangeDialog(
                  headingMsg: AppLocalizations.of(context)!.translate(
                      'shipment') +
                      " ${shipment?.data?.main?.startTime == null
                          ? AppLocalizations.of(context)!.translate('start')
                          : AppLocalizations.of(context)!.translate('end')}",
                  descriptionMsg: AppLocalizations.of(context)!
                      .translate('are_you_sure_want_to') +
                      " ${shipment?.data?.main?.startTime == null
                          ? AppLocalizations.of(context)!.translate('start')
                          : AppLocalizations.of(context)!.translate(
                          'end')} shipment",
                  btnTitle: shipment?.data?.main?.startTime == null
                      ? AppLocalizations.of(context)!.translate('start')
                      : AppLocalizations.of(context)!.translate('end'),
                  isTripStartStatus: shipment?.data?.main?.startTime == null,
                  shipmentId: shipment?.data?.main?.shipmentId ?? '0',
                  jobNo: shipment?.data?.main?.tmsShpRequestNo ?? '',
                  callback: getData
              )
      );
    } else {
      LoadingService().showToast(
          msg: 'Need to visit or skip locations before end shipment');
    }
  }

  getQrCodeAvailability() async {
    var res = await ShipmentService().getQrCodeAvailability();
    setState(() {
      isQrAvailable = res;
    });
  }

  showOption() {
    if (shipment?.data?.main?.loading_unloading_from_mapp == '1') {
      if (shipment?.data?.main?.tms_shp_pickup_door_open == null) {
        return 'Loading Start';
        // loadingStart();
      } else if (shipment?.data?.main?.tms_shp_pickup_door_close == null) {
        // loadingEnd();
        return 'Loading End';
      } else if (!isIn(
          shipment?.data?.viaLocations?[0].tmsSvlEntActualDatetimeIn) &&
          shipment?.data?.viaLocations?[0].tmsSvlEntDoorOpen == null) {
        // unloadingStart();
        return 'Unloading Start';
      } else if (!isIn(
          shipment?.data?.viaLocations?[0].tmsSvlEntActualDatetimeIn) &&
          shipment?.data?.viaLocations?[0].tmsSvlEntDoorClose == null) {
        // unloadingEnd();
        return 'Unloading End';
      }
    }

    if (shipment?.data?.main?.startTime == null) {
      return 'Shipment Start';
    } else {
      return 'Shipment End';
    }
  }

  callOption() {
    if (shipment?.data?.main?.loading_unloading_from_mapp == '1') {
      if (shipment?.data?.main?.tms_shp_pickup_door_open == null) {
        loadingStart();
        return 'Loading Start';
      } else if (shipment?.data?.main?.tms_shp_pickup_door_close == null) {
        loadingEnd();
        return 'Loading End';
      } else if (!isIn(
          shipment?.data?.viaLocations?[0].tmsSvlEntActualDatetimeIn) &&
          shipment?.data?.viaLocations?[0].tmsSvlEntDoorOpen == null) {
        unloadingStart();
        return 'Unloading Start';
      } else if (!isIn(
          shipment?.data?.viaLocations?[0].tmsSvlEntActualDatetimeIn) &&
          shipment?.data?.viaLocations?[0].tmsSvlEntDoorClose == null) {
        unloadingEnd();
        return 'Unloading End';
      }
    }

    if (shipment?.data?.main?.startTime == null) {
      startEnd();
      return 'In';
    } else {
      startEnd();
      return 'Out';
    }
  }

    _getLocation() async {
    try {
      final loc.LocationData _locationResult = await location.getLocation();
      await FirebaseFirestore.instance.collection('location').doc(_deviceId).set({
        'lat': _locationResult.latitude,
        'long': _locationResult.longitude,
        'speed': _locationResult.speed!.toInt(),
        'time': DateTime.now(),
       // 'phone': "0773999995",
      }, SetOptions(merge: true));
    } catch (e) {
      print(e);
    }
    _listenLocation();
  }

  Future<void> _listenLocation() async {
    _locationSubscription = location.onLocationChanged.handleError((onError) {
      print(onError);
      _locationSubscription?.cancel();
      setState(() {
        _locationSubscription = null;
      });
    }).listen((loc.LocationData currentlocation) async {
      if((currentlocation.speed ?? 0) > 1) {
        await FirebaseFirestore.instance.collection('location').doc(_deviceId).set({
          'lat': currentlocation.latitude,
          'long': currentlocation.longitude,
          'speed': currentlocation.speed!.toInt(),
          'time': DateTime.now(),
         // 'phone': "0773999995",
        },SetOptions(merge: true)).whenComplete(() async {
          await FirebaseFirestore.instance.collection('history').add({
            'lat': currentlocation.latitude,
            'long': currentlocation.longitude,
            'speed': currentlocation.speed!.toInt(),
            'time': DateTime.now(),
            'device_id' : _deviceId,
           // 'phone': "0773999995",
          });
        });
      }
    });
  }

  _stopListening() {
    _locationSubscription?.cancel();
    setState(() {
      _locationSubscription = null;
    });
  }

  _requestPermission() async {
    var status = await Permission.location.request();
    if (status.isGranted) {
      print('done');
    } else if (status.isDenied) {
      _requestPermission();
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery
        .of(context)
        .size
        .width;

    var timeFormat = DateFormat('HH:mm');
    var dateFormat = DateFormat('yyyy-MM-dd');
    var now = DateTime.now();
    shipment?.data?.viaLocations?.sort((a, b) =>
        a.delivery_priority!.compareTo(b.delivery_priority!));
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.translate('current_job')),
        backgroundColor: mainAppColor,
        // actions: [
        //   IconButton(
        //     icon: const Icon(
        //       Icons.add,
        //       color: Colors.white,
        //     ),
        //     onPressed: () {
        //      // _addItem();
        //       _getLocation();
        //     },
        //   )
        // ],
      ),
      body:
      Container(
        padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
        color: Colors.white,
        child: SingleChildScrollView(
          child:
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                children: [
                  Slidable(
                    key: const ValueKey(0),
                    startActionPane: ActionPane(
                      motion: const ScrollMotion(),
                      // dismissible: DismissiblePane(onDismissed: () {}),
                      children: [
                        SlidableAction(
                          onPressed: (context) async {
                            callOption();
                            if (showOption() == 'Shipment Start') {
                              _addItem();
                              _getLocation();
                              // _showPopup();
                            } else if (showOption() == 'Shipment End') {
                              print('Shipment End');
                              _getLocation();


                              if (_journals.isNotEmpty) {
                                 _offlineDataPass();
                                print('yes');
                              } else if (_journals.isEmpty) {
                                // print('No');
                              }
                            }
                          },
                          backgroundColor: showOption() == 'Shipment Start' ||
                              showOption() == 'Loading Start'
                              ? Colors.green
                              : const Color(0xFFFE4A49),
                          foregroundColor: Colors.white,
                          icon: Icons.map,
                          label: showOption(),
                        ),
                      ],
                    ),
                    child: CurrentJobsSummaryView(

                      duration: "-",
                      end: shipment?.data?.main?.endTime != null
                          ? timeFormat.format(DateTime.parse(
                          shipment?.data?.main?.endTime ?? ''))
                          : null,
                      start: shipment?.data?.main?.startTime != null
                          ? timeFormat.format(DateTime.parse(
                          shipment?.data?.main?.startTime ?? ''))
                          : null,
                      fromLoc: shipment?.data?.main?.startLocation,
                      jobDate: dateFormat.format(now),
                      jobNumber: shipment?.data?.main?.tmsShpRequestNo,
                      toLoc: shipment?.data?.main?.endLocation,
                      totalMileage: shipment?.data?.main?.totalMileage,
                      unLoad: shipment?.data?.main?.unloadTime.toString(),
                      isStart: shipment?.data?.main?.startTime == null,
                      longPress: () async {},
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  const Divider(
                    thickness: 1.5,
                  ),
                  const SizedBox(
                    height: 2,
                  ),
                ],
              ),
              Column(
                children: List.generate(
                    shipment?.data?.viaLocations?.length ?? 0,
                        (index) {
                      return Column(
                        children: [
                          CurrentJobItem(
                              index: index,
                              selected: !isIn(shipment?.data?.viaLocations?[0]
                                  .tmsSvlEntActualDatetimeIn),
                              fromLoc: shipment?.data?.viaLocations?[index]
                                  .from,
                              toLoc: shipment
                                  ?.data?.viaLocations?[index].tmsSvlEntLocName,
                              long:
                              shipment?.data?.viaLocations?[index]
                                  .deliveryLocLon ??
                                  '',
                              lat: shipment?.data?.viaLocations?[index]
                                  .deliveryLocLat ??
                                  '',
                              viaLocations: shipment?.data?.viaLocations,
                              isFinished: isBothCompleted(shipment
                                  ?.data
                                  ?.viaLocations?[index]
                                  .tmsSvlEntActualDatetimeOut),
                              isStarted: !isIn(shipment?.data
                                  ?.viaLocations?[index]
                                  .tmsSvlEntActualDatetimeIn),
                              enabled: index == 0 &&
                                  !isBothCompleted(shipment
                                      ?.data
                                      ?.viaLocations?[index]
                                      .tmsSvlEntActualDatetimeOut),
                              isSkipped: shipment?.data?.viaLocations![index]
                                  .tmsSvlEntVisited ==
                                  "No",
                              duration: "-",
                              unLoad: shipment?.data?.viaLocations?[index]
                                  .unloadTime
                                  .toString(),
                              eTA: shipment?.data?.viaLocations?[index]
                                  .tmsSvlEntEstimatedIn !=
                                  null
                                  ? timeFormat.format(
                                  DateTime.parse(
                                      shipment?.data?.viaLocations?[index]
                                          .tmsSvlEntEstimatedIn ?? ''))
                                  : null,
                              departure: shipment?.data?.viaLocations?[index]
                                  .tmsSvlEntEstimatedOut != null ? timeFormat
                                  .format(DateTime.parse(
                                  shipment?.data?.viaLocations?[index]
                                      .tmsSvlEntEstimatedOut ?? '')) : null,
                              mileage: shipment?.data?.viaLocations?[index]
                                  .tmsSvlEntDistance,
                              callBtnAction: () async {
                                launch(
                                    "tel://${shipment?.data
                                        ?.viaLocations?[index]
                                        .tmsSvlEntContactNo}");
                              },
                              verticalBarColor: index == 0 && !isBothCompleted(
                                  shipment?.data?.viaLocations?[index]
                                      .tmsSvlEntActualDatetimeOut)
                                  ? Colors.green
                                  : isIn(shipment?.data?.viaLocations?[index]
                                  .tmsSvlEntActualDatetimeIn)
                                  ? Colors.yellow
                                  : isBothCompleted(shipment?.data
                                  ?.viaLocations?[index]
                                  .tmsSvlEntActualDatetimeOut)
                                  ? Colors.blue
                                  : Colors.green,
                              longPress: () async {
                                if (shipment?.data?.main?.startTime != null) {
                                  showDialog(
                                    context: context,
                                    builder: (context) =>
                                        LocationStatusChangeDialog(
                                            isQrAvailable: isQrAvailable,
                                            signature_added: shipment
                                                ?.data
                                                ?.viaLocations?[index]
                                                .signature_added ??
                                                0,
                                            headingMsg: AppLocalizations.of(
                                                context)!.translate(
                                                'location') +
                                                " ${isIn(shipment?.data
                                                    ?.viaLocations?[index]
                                                    .tmsSvlEntActualDatetimeIn)
                                                    ? AppLocalizations.of(
                                                    context)!.translate('in')
                                                    : AppLocalizations.of(
                                                    context)!.translate(
                                                    'out')}",
                                            descriptionMsg:
                                            AppLocalizations.of(context)!
                                                .translate(
                                                'are_you_sure_want_to') +
                                                " ${isIn(shipment?.data
                                                    ?.viaLocations?[index]
                                                    .tmsSvlEntActualDatetimeIn)
                                                    ? AppLocalizations.of(
                                                    context)!.translate('in')
                                                    : AppLocalizations.of(
                                                    context)!.translate(
                                                    'out')} " +
                                                AppLocalizations.of(context)!
                                                    .translate('location'),


                                            btnTitle: isIn(shipment?.data
                                                ?.viaLocations?[index]
                                                .tmsSvlEntActualDatetimeIn)
                                                ? AppLocalizations.of(
                                                context)!
                                                .translate('in')
                                                : AppLocalizations.of(
                                                context)!
                                                .translate('out'),
                                            buttonColor: isIn(shipment?.data
                                                ?.viaLocations?[index]
                                                .tmsSvlEntActualDatetimeIn)
                                                ? Colors.blue.shade900
                                                : Colors.orange.shade900,
                                            iconColor: isIn(shipment?.data
                                                ?.viaLocations?[index]
                                                .tmsSvlEntActualDatetimeIn)
                                                ? Colors.blue.shade300
                                                : Colors.orange.shade300,
                                            isIn: isIn(shipment?.data
                                                ?.viaLocations?[index]
                                                .tmsSvlEntActualDatetimeIn),
                                            shipmentId: shipment?.data?.main
                                                ?.shipmentId ?? '0',
                                            tms_shp_delivery_loc: shipment
                                                ?.data?.viaLocations?[index]
                                                .tmsLocId ?? '0',
                                            location: shipment?.data
                                                ?.viaLocations?[index]
                                                .tmsSvlEntLocName ?? '',
                                            callback: getData),);
                                }

                                //_deleteItem();
                              },
                              tms_shp_id: shipment?.data?.main?.shipmentId,
                              delivery_loc_id: shipment?.data
                                  ?.viaLocations?[index].tmsLocId,
                              callback: getData,
                             ),
                          const SizedBox(
                            height: 2,
                          ),
                          const Divider(),
                        ],
                      );
                    }
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton:
      !isIn(shipment?.data?.viaLocations?[0].tmsSvlEntActualDatetimeIn)
          ? FloatingActionButton(
        child: const Text('ePOD'),
        backgroundColor: Colors.black,
        onPressed: () {
          if (!isIn(shipment
              ?.data?.viaLocations?[0].tmsSvlEntActualDatetimeIn)) {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      EpodView(
                        shipment: shipment,
                        shipmentId:
                        shipment?.data?.main?.shipmentId ?? '',
                        tmsLocId: shipment
                            ?.data?.viaLocations?[0].tmsLocId ??
                            '',
                        orderEntries: shipment?.data?.viaLocations?[0]
                            .orderEntries ??
                            [],
                        locationId: shipment
                            ?.data?.viaLocations?[0].tmsLocId ??
                            '',
                        callback: getData,
                      )),
            );
          }
        },
      )
          : Container(),
    );
  }

  bool isIn(time) {
    return time == null || time == 'N/A';
  }

  bool isBothCompleted(time) {
    return time != null && time != 'N/A';
  }
}

class CurrentJobsSummaryView extends StatelessWidget {
  final String? jobNumber;
  final String? jobDate;
  final String? fromLoc;
  final String? toLoc;
  final String? duration;
  final String? unLoad;
  final String? start;
  final String? end;
  final String? totalMileage;
  final VoidCallback longPress;
  final bool isStart;

  const CurrentJobsSummaryView({
    required this.jobNumber,
    required this.jobDate,
    required this.fromLoc,
    required this.toLoc,
    required this.duration,
    required this.unLoad,
    required this.start,
    required this.end,
    required this.totalMileage,
    required this.longPress,
    required this.isStart});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: longPress,
      child: Column(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    jobNumber ?? '-',
                    style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    jobDate ?? '-',
                    style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                width: MediaQuery
                    .of(context)
                    .size
                    .width,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Row(
                    //       children: [
                    //         Padding(
                    //           padding: const EdgeInsets.only(right: 8.0),
                    //           child: Icon(
                    //             Icons.location_on,
                    //             color: Colors.green,
                    //             size: 15,
                    //           ),
                    //         ),
                    //         Text(
                    //           AppLocalizations.of(context)!.translate('FROM') + " ",
                    //           style: TextStyle(
                    //             fontSize: 15,
                    //             color: Colors.black,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //     Flexible(
                    //       child: Text(
                    //         fromLoc ?? '-',
                    //         // overflow: TextOverflow.clip,
                    //         style: TextStyle(
                    //             fontSize: 13,
                    //             color: Colors.green,
                    //             fontWeight: FontWeight.bold),
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(right: 8.0),
                          child: Icon(
                            Icons.location_on,
                            color: Colors.green,
                            size: 15,
                          ),
                        ),
                        Expanded(
                          child: ListTile(
                            dense: true,
                            minVerticalPadding: 0,
                            contentPadding: EdgeInsets.zero,
                            visualDensity: const VisualDensity(horizontal: 0,
                                vertical: -4),
                            leading: Text(
                              AppLocalizations.of(context)!.translate('FROM') +
                                  " ",
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.black,
                              ),
                            ),
                            horizontalTitleGap: 10,
                            title: Wrap(
                              children: [
                                Text(
                                  fromLoc ?? '-',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Row(
                    //   children: [
                    //     Padding(
                    //       padding: const EdgeInsets.only(left: 7.0),
                    //       child: DottedLine(
                    //         direction: Axis.vertical,
                    //         lineLength: 10.0,
                    //         lineThickness: 1.0,
                    //         dashLength: 2.0,
                    //         dashColor: Colors.grey,
                    //         dashRadius: 0.0,
                    //         dashGapLength: 4.0,
                    //         dashGapColor: Colors.transparent,
                    //         dashGapRadius: 0.0,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    Row(
                      children: [
                        const Padding(
                            padding: EdgeInsets.only(right: 8.0, left: 3),
                            child: const Icon(
                              Icons.circle,
                              color: Colors.orange,
                              size: 11,
                            )),
                        Expanded(
                          child: ListTile(
                            dense: true,
                            minVerticalPadding: 0,
                            contentPadding: EdgeInsets.zero,
                            visualDensity: const VisualDensity(horizontal: 0,
                                vertical: -4),
                            horizontalTitleGap: 10,
                            leading: Text(
                              AppLocalizations.of(context)!.translate('TO') +
                                  " ",
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.black,
                              ),
                            ),
                            minLeadingWidth: 20,
                            title: Wrap(
                              children: [Text(
                                toLoc ?? '-',
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold),
                              ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Row(
                    //       children: [
                    //         Padding(
                    //             padding: const EdgeInsets.only(right: 8.0, left: 3),
                    //             child: Icon(
                    //               Icons.circle,
                    //               color: Colors.orange,
                    //               size: 11,
                    //             )),
                    //         Text(
                    //           AppLocalizations.of(context)!.translate('TO') + " ",
                    //           style: TextStyle(
                    //             fontSize: 15,
                    //             color: Colors.black,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //     Text(
                    //       toLoc ?? '-',
                    //       maxLines: 2,
                    //       overflow: TextOverflow.ellipsis,
                    //       style: TextStyle(
                    //           fontSize: 13,
                    //           color: Colors.red,
                    //           fontWeight: FontWeight.bold),
                    //     ),
                    //   ],
                    // ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        AppLocalizations.of(context)!.translate('START') +
                            " - ",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        start ?? '     -',
                        style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        AppLocalizations.of(context)!.translate('END') + " - ",
                        style: const TextStyle(
                            fontSize: 14, color: Colors.black),
                      ),
                      Text(
                        end ?? '     -            ',
                        style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(0, 6, 0, 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          AppLocalizations.of(context)!.translate('DURATION') +
                              " - ",
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black),
                        ),
                        Text(
                          duration ?? '-',
                          style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          AppLocalizations.of(context)!.translate('UNLOAD') +
                              " - ",
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black),
                        ),
                        Text(
                          '      ${unLoad ?? '-'}',
                          style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Text(
                    AppLocalizations.of(context)!.translate('TOTAL_MILEAGE') +
                        " - " +
                        (totalMileage ?? '-'),
                    style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );

    // return ListTile(
    //   onTap: longPress,
    //   title: ,
    // )
  }
}




