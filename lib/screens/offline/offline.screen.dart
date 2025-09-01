import 'dart:convert';

import 'package:e_driver/models/shpment.dart';
import 'package:e_driver/screens/offline/ofline_location_satus_change_dialog.dart';
import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/settings/constants.dart';
import 'package:e_driver/widgets/sql_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;

import '../../shared_widgets/alert_views/location_status_change_alert.dart';
import '../../shared_widgets/rectangular_button.dart';

class Offline extends StatefulWidget {
  Function? callback;

  Offline({this.callback});

  @override
  State<Offline> createState() => _OfflineState();
}

class _OfflineState extends State<Offline> {
  Shipment? shipment;
  bool isQrAvailable = false;

  @override
  void initState() {
    _refreshJournals();
    super.initState();
    print(_journals);
  }

  List<Map<String, dynamic>> _journals = [];

  void _refreshJournals() async {
    final data = await SQLHelper.getItems();
    setState(() {
      _journals = data;
      // _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    List<bool> cardEnabledList =
        List.generate(_journals.length, (index) => true);
    shipment?.data?.viaLocations
        ?.sort((a, b) => a.delivery_priority!.compareTo(b.delivery_priority!));
    //var aa = jsonEncode(toMap());
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offline Jobs'),
        backgroundColor: offlineColor,
      ),
      body: _journals.isEmpty
          ? Center(
              child: Text(
                AppLocalizations.of(context)!.translate('no_jobs'),
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),
            )
          : Container(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
              color: Colors.white,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Column(
                      children: const [
                        Slidable(
                          key: ValueKey(0),
                          child: OfflineJobSummary(),
                        ),
                        SizedBox(
                          height: 8,
                        ),
                        Divider(
                          thickness: 1.5,
                        ),
                        SizedBox(
                          height: 2,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 450,
                      child: ListView.builder(
                        itemCount: _journals.length,
                        itemBuilder: (context, index) => Card(
                            color: cardEnabledList[index]
                                ? Color(0xFFE5E0E0)
                                : Colors.grey,
                            margin: const EdgeInsets.all(10),
                            child: GestureDetector(
                              onLongPress: () {
                                if (!cardEnabledList[index])
                                  return; // Check if card is enabled

                                cardEnabledList[index] = false;
                                if (_journals[index]['status'] == '0') {
                                  showDialog(
                                      context: context,
                                      builder: (context) => OfflineLocationChangeDialog(
                                        whenDone: (v){
                                         if(v){
                                           _refreshJournals();
                                         }
                                        },
                                          headingMsg: AppLocalizations.of(context)!
                                                  .translate('location') +
                                              AppLocalizations.of(context)!
                                                  .translate('in'),
                                          descriptionMsg:
                                              AppLocalizations.of(context)!.translate('are_you_sure_want_to') +
                                                  AppLocalizations.of(context)!
                                                      .translate('in'),
                                          btnTitle: AppLocalizations.of(context)!
                                              .translate('in'),
                                          iconColor: Colors.blue.shade300,
                                          shipmentId: _journals[index]
                                                  ['shipment_no'] ??
                                              '0',
                                          tms_shp_delivery_loc_id:
                                              _journals[index]['loc_id'] ?? '0',
                                          location:
                                              _journals[index]['loc_name'] ?? '',
                                          buttonColor: Colors.blue.shade900)).then((value) {
                                    cardEnabledList[index] = false;
                                    setState(() {

                                    });
                                  });

                                  // callback: getData));
                                } else {
                                  showModalBottomSheet(
                                    shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.vertical(
                                            top: Radius.circular(30))),
                                    context: context,
                                    builder: (BuildContext c) {
                                      return SizedBox(
                                        height: 320,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          //mainAxisAlignment: MainAxisAlignment.center,
                                          // mainAxisSize: MainAxisSize.min,
                                          children: <Widget>[
                                            const Image(
                                              image: AssetImage(
                                                  'assets/visited.png'),
                                              height: 150,
                                            ),
                                            SizedBox(
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height /
                                                  55,
                                            ),
                                            const Padding(
                                              padding: EdgeInsets.only(top: 20),
                                              child: Text(
                                                'Already Visited',
                                                style: TextStyle(
                                                    letterSpacing: 0.5,
                                                    color: Colors.red,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 20,
                                                    fontFamily: 'Helvetica'),
                                              ),
                                            ),
                                            SizedBox(
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height /
                                                  35,
                                            ),
                                            RectangularButton(
                                              text: "Ok",
                                              buttonSize: Size(width - 180, 46),
                                              fontSize: 20,
                                              action: () async {

                                                Navigator.of(context).pop();

                                                // Navigator.of(context).pushAndRemoveUntil(
                                                //     MaterialPageRoute(
                                                //         builder: (context) =>   Offline()),
                                                //         (Route<dynamic> route) => false);
                                              },
                                              backgroundColor: Color(0xFF77BED2),
                                              foregroundColor: Colors.white,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                }
                              },
                              child: ListTile(
                                  title: Text(_journals[index]['loc_name']),
                                  subtitle: Text(_journals[index]['loc_id']),
                                  trailing: Text(
                                    _journals[index]['l_status'],
                                    style: const TextStyle(
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold),
                                  )),
                            )),
                      ),
                    ),
                    const SizedBox(
                      height: 60,
                    )
                  ],
                ),
              ),
            ),
    );
  }

  bool isIn(time) {
    return time == null || time == 'N/A';
  }

  bool isBothCompleted(time) {
    return time != null && time != 'N/A';
  }
}

class OfflineJobSummary extends StatefulWidget {
  const OfflineJobSummary({Key? key}) : super(key: key);

  @override
  State<OfflineJobSummary> createState() => _OfflineJobSummaryState();
}

class _OfflineJobSummaryState extends State<OfflineJobSummary> {
  @override
  void initState() {
    //getData(loading: true);
    // getQrCodeAvailability();
    _refreshJournals();

    super.initState();
    //print(_journals);
  }

  List<Map<String, dynamic>> _journals = [];
  bool _isLoading = true;

  void _refreshJournals() async {
    final data = await SQLHelper.getItems();
    setState(() {
      _journals = data;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _isLoading
        ? const Center(
            child: CircularProgressIndicator(),
          )
        : GestureDetector(
            //onLongPress: longPress,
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
                            'S${DateFormat("yyyy").format(DateTime.now())}-${_journals.first['shipment_no']}',
                            style: const TextStyle(
                                fontSize: 15,
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          ),
                        ]),
                    //     SizedBox(
                    //       height: 10,
                    //     ),
                    //     Text(
                    //       jobDate ?? '-',
                    //       style: TextStyle(
                    //           fontSize: 15,
                    //           color: Colors.black,
                    //           fontWeight: FontWeight.bold),
                    //     ),
                    //   ],
                    // ),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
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
                                  visualDensity: const VisualDensity(
                                      horizontal: 0, vertical: -4),
                                  leading: Text(
                                    AppLocalizations.of(context)!
                                            .translate('FROM') +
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
                                        _journals.first['loc_name'] ?? '-',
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
                          Row(
                            children: [
                              const Padding(
                                  padding: EdgeInsets.only(right: 8.0, left: 3),
                                  child: Icon(
                                    Icons.circle,
                                    color: Colors.orange,
                                    size: 11,
                                  )),
                              Expanded(
                                child: ListTile(
                                  dense: true,
                                  minVerticalPadding: 0,
                                  contentPadding: EdgeInsets.zero,
                                  visualDensity: const VisualDensity(
                                      horizontal: 0, vertical: -4),
                                  horizontalTitleGap: 10,
                                  leading: Text(
                                    AppLocalizations.of(context)!
                                            .translate('TO') +
                                        " ",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      color: Colors.black,
                                    ),
                                  ),
                                  minLeadingWidth: 20,
                                  title: Wrap(
                                    children: [
                                      Text(
                                        _journals.last['loc_name'] ?? '-',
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
                          )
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
                            // Text(
                            //   start ?? '     -',
                            //   style: TextStyle(
                            //       fontSize: 14,
                            //       color: Colors.grey,
                            //       fontWeight: FontWeight.bold),
                            // ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              AppLocalizations.of(context)!.translate('END') +
                                  " - ",
                              style: const TextStyle(
                                  fontSize: 14, color: Colors.black),
                            ),
                            // Text(
                            //   end ?? '     -            ',
                            //   style: TextStyle(
                            //       fontSize: 14,
                            //       color: Colors.grey,
                            //       fontWeight: FontWeight.bold),
                            // ),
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
                                AppLocalizations.of(context)!
                                        .translate('DURATION') +
                                    " - ",
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black),
                              ),
                              // Text(
                              //   duration ?? '-',
                              //   style: TextStyle(
                              //       fontSize: 14,
                              //       color: Colors.grey,
                              //       fontWeight: FontWeight.bold),
                              // ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                AppLocalizations.of(context)!
                                        .translate('UNLOAD') +
                                    " - ",
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black),
                              ),
                              // Text(
                              //   '      ${unLoad ?? '-'}',
                              //   style: TextStyle(
                              //       fontSize: 14,
                              //       color: Colors.grey,
                              //       fontWeight: FontWeight.bold),
                              // ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Row(
                    //   children: [
                    //     Text(
                    //       AppLocalizations.of(context)!.translate('TOTAL_MILEAGE') +
                    //           " - " +
                    //           (totalMileage ?? '-'),
                    //       style: TextStyle(
                    //           fontSize: 14,
                    //           color: Colors.black,
                    //           fontWeight: FontWeight.bold),
                    //     ),
                    //   ],
                    // )
                  ],
                ),
              ],
            ),
          );
  }
}
