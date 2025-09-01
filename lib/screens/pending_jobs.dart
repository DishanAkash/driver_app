import 'package:e_driver/screens/current_jobs.dart';
import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/services/shipment_service.dart';
import 'package:e_driver/settings/constants.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PendingJobs extends StatefulWidget {
  const PendingJobs({Key? key}) : super(key: key);

  @override
  State<PendingJobs> createState() => _PendingJobsState();
}

class _PendingJobsState extends State<PendingJobs> {
  @override
  List historyData = [];

  @override
  void initState() {
    getData();
    super.initState();
  }

  getData() async {
    var res = await ShipmentService().getPending();
    setState(() {
      historyData = res;
    });
  }

  @override
  Widget build(BuildContext context) {
    var timeFormat = DateFormat('HH:mm');
    var dateFormat = DateFormat('yyyy-MM-dd');
    var now = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.translate('pending_jobs')),
        backgroundColor: mainAppColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ListView(
          children: List.generate(
            historyData.length,
            (index) => Column(
              children: [
                CurrentJobsSummaryView(
                  duration: '-',
                  end: '-',
                  start: '-',
                  fromLoc: historyData[index].pickUpLocation,
                  jobDate: '-',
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
                            style: TextStyle(fontSize: 9, color: Colors.white)),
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
    );
  }
}
