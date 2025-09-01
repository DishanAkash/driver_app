import 'package:e_driver/models/history.dart';
import 'package:e_driver/screens/current_jobs.dart';
import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/services/shipment_service.dart';
import 'package:e_driver/settings/constants.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List historyData = [];
  bool showWeekly = true;

  @override
  void initState() {
    getData();
    super.initState();
  }

  getData() async {
    var res = await ShipmentService().getHistory(showWeekly ? 7 : 30);
    setState(() {
      historyData = res;
    });
  }

  @override
  Widget build(BuildContext context) {
    var timeFormat = DateFormat('HH:mm');
    var dateFormat = DateFormat('yyyy-MM-dd');
    var now = DateTime.now();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
            title: Text(AppLocalizations.of(context)!.translate('history')),
            backgroundColor: mainAppColor,
            bottom: PreferredSize(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TextButton(
                        onPressed: () {
                          setState(() {
                            showWeekly = true;
                          });
                          getData();
                        },
                        child: Text(
                          'Weekly',
                          style: TextStyle(
                              color: showWeekly ? Colors.white : Colors.grey),
                        )),
                    TextButton(
                        onPressed: () {
                          setState(() {
                            showWeekly = false;
                          });
                          getData();
                        },
                        child: Text('Monthly',
                            style: TextStyle(
                                color:
                                    showWeekly ? Colors.grey : Colors.white)))
                  ],
                ),
                preferredSize: Size.fromHeight(40.0))),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: ListView(
            children: List.generate(
              historyData.length,
              (index) => Column(
                children: [
                  CurrentJobsSummaryView(
                    duration: historyData[index].duration,
                    end: historyData[index].tmsShpShipmentEnd != null
                        ? timeFormat.format(DateTime.parse(
                            historyData[index].tmsShpShipmentEnd ?? ''))
                        : null,
                    start: historyData[index].tmsShpShipmentStart != null
                        ? timeFormat.format(DateTime.parse(
                            historyData[index].tmsShpShipmentStart ?? ''))
                        : null,
                    fromLoc: historyData[index].pickUpLocation,
                    jobDate: dateFormat.format(DateTime.parse(
                        historyData[index].tmsShpShipmentStart ?? '')),
                    jobNumber: historyData[index].tmsShpRequestNo,
                    toLoc: historyData[index].deliveryLocation,
                    totalMileage: historyData[index].tmsShpTotalMileage,
                    unLoad: historyData[index].unloadTime.toString(),
                    isStart: true,
                    longPress: () async {},
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: historyData[index].tmsShpStatus == 'CMT'
                              ? Colors.green
                              : historyData[index].tmsShpStatus == 'CNF'
                                  ? Colors.lime
                                  : historyData[index].tmsShpStatus == 'FCN'
                                      ? Colors.orange
                                      : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        width: 100,
                        child: Padding(
                          padding: EdgeInsets.all(4.0),
                          child: Text(
                              historyData[index].tmsShpStatus == 'CMT'
                                  ? 'COMPLETED'
                                  : historyData[index].tmsShpStatus == 'CNF'
                                      ? 'CONFIRMED'
                                      : historyData[index].tmsShpStatus == 'FCN'
                                          ? 'FINAL CONFIMED'
                                          : '',
                              textAlign: TextAlign.center,
                              style:
                                  TextStyle(fontSize: 9, color: Colors.white)),
                        ),
                      ),
                    ],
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
            ),
          ),
        ),
      ),
    );
  }
}
