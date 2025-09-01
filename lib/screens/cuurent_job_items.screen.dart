
import 'package:e_driver/models/shpment.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/loading_service.dart';
import '../services/localization_service.dart';
import '../services/shipment_service.dart';
import '../widgets/sql_helper.dart';

class CurrentJobItem extends StatefulWidget {
  final int index;
  final String? fromLoc;
  final String? toLoc;
  final String? duration;
  final String? unLoad;
  final String? eTA;
  final String? departure;
  final String? mileage;
  final VoidCallback callBtnAction;
  final Color verticalBarColor;
  final VoidCallback longPress;
  final String long;
  final String lat;
  final bool enabled;
  final String? tms_shp_id;
  final String? delivery_loc_id;
  final Function callback;
  final bool isFinished;
  final bool isSkipped;
  final List<ViaLocations>? viaLocations;
  final bool isStarted;
  final bool selected;

  CurrentJobItem({
    required this.fromLoc,
    required this.selected,
    required this.index,
    required this.toLoc,
    required this.duration,
    required this.unLoad,
    required this.eTA,
    required this.departure,
    required this.mileage,
    required this.callBtnAction,
    required this.verticalBarColor,
    required this.longPress,
    required this.long,
    required this.lat,
    required this.enabled,
    required this.tms_shp_id,
    required this.delivery_loc_id,
    required this.callback,
    required this.isFinished,
    required this.isSkipped,
    required this.viaLocations,
    required this.isStarted,
  });

  @override
  State<CurrentJobItem> createState() => _CurrentJobItemState();
}

class _CurrentJobItemState extends State<CurrentJobItem> {
  TextEditingController reason = TextEditingController();

  var reasonValue = 'Shop Closed';
  List priorityList = [];

  @override
  void initState() {
   // setPriorityList();
    super.initState();
  }

  // Future<void> _addItem() async {
  //   await SQLHelper.createItem(
  //       widget.fromLoc.toString(),widget.tms_shp_id.toString());
  // }

  // void _deleteItem(String id) async {
  //   await SQLHelper.deleteItem(id);
  //   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
  //     content: Text('Successfully deleted a journal!'),
  //   ));
  // }



  // setPriorityList() {
  //   var i = 1;
  //   widget.viaLocations?.forEach((v) {
  //     priorityList.add({"delivery_loc_id": v.tmsLocId, "priority_no": i});
  //     i++;
  //   });
  //   print('what is this');
  //   print(priorityList);
  // }

  @override
  Widget build(BuildContext context) {
    bool isEnabled = widget.enabled;
    return Slidable(
        key: const ValueKey(0),
        startActionPane: ActionPane(
          motion: const ScrollMotion(),
          // dismissible: DismissiblePane(onDismissed: () {}),
          children: [
            if (!widget.isFinished)
              // SlidableAction(
              //   onPressed: (context) async {
              //
              //       String googleUrl =
              //           'https://www.google.com/maps/search/?api=1&query=${widget.lat},${widget.long}';
              //       // OverlayService().show();
              //       final BubbleOverlay bubbleOverlay = BubbleOverlay();
              //       bubbleOverlay.openBubble(
              //           topIconAsset: 'assets/delivery_truck.png',
              //           backgroundColor: '#3F5AA6',
              //           topText: 'EDriver',
              //           bottomText: 'Tap to open');
              //
              //       if (await canLaunch(googleUrl)) {
              //         await launch(googleUrl);
              //       } else {
              //         throw 'Could not open the map.';
              //       }
              //
              //   },
              //   backgroundColor: Color(0xFFFE4A49),
              //   foregroundColor: Colors.white,
              //   icon: Icons.map,
              //   label:
              //       AppLocalizations.of(context)!.translate('start_navigation'),
              // ),
            if (!widget.isFinished)
              SlidableAction(
                onPressed: (context) async {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) =>
                          AlertDialog(
                              // backgroundColor: Colors.grey,
                              content: StatefulBuilder(
                                  // You need this, notice the parameters below:
                                  builder: (BuildContext context,
                                      StateSetter setState) {
                                return SizedBox(
                                  width: 450,
                                  height: 490,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      const Image(
                                        image: AssetImage('assets/city.jpg'),
                                        height: 200,
                                      ),
                                      const Text(
                                        "Skip Location",
                                        style: TextStyle(
                                            fontSize: 18,
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                            30, 15, 30, 20),
                                        child: DropdownButton<String>(
                                          value: reasonValue,
                                          isExpanded: true,
                                          icon:
                                              const Icon(Icons.arrow_downward),
                                          elevation: 16,
                                          underline: Container(
                                            height: 1,
                                            color: Colors.black,
                                          ),
                                          onChanged: (String? newValue) {
                                            setState(() {
                                              reasonValue = newValue ?? '';
                                            });
                                          },
                                          items: <String>[
                                            'Shop Closed',
                                            'Wrong Itmes',
                                            'Order Returns',
                                            'Order Cancelled',
                                            'Wrong Order',
                                            'Wrong Customer'
                                          ].map<DropdownMenuItem<String>>(
                                              (String value) {
                                            return DropdownMenuItem<String>(
                                              value: value,
                                              child: Text(value),
                                            );
                                          }).toList(),
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () async {
                                          var res = await ShipmentService()
                                              .skipLocation(
                                                  widget.tms_shp_id,
                                                  widget.delivery_loc_id,
                                                  reason.text);
                                          widget.callback();
                                          if (res) {
                                            Navigator.of(context).pop();
                                          }
                                        },
                                        child: const CircleAvatar(
                                          radius:50,
                                          child: Center(
                                            child: Text(
                                              'OK',
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 22),
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              }),

                          ),);
                },
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                icon: Icons.skip_next_outlined,
                label: AppLocalizations.of(context)!.translate('skip_trip'),
              ),
            Visibility(
              visible:
                  !widget.selected && !widget.isFinished && widget.index > 0,
              child: SlidableAction(
                onPressed: (context) async {
                  if (widget.isStarted) {
                    LoadingService().showToast(
                        msg:
                            'Top Location must complete before prioritize locations.');
                  } else {
                    priorityList = [];
                   // print(priorityList);
                    var j = 2;
                    var item = widget.viaLocations?.elementAt(widget.index);

                      priorityList.add(
                          {"delivery_loc_id": item?.tmsLocId, "priority_no": 1});
                      // j++;
                   // print('aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa');
                    //     print(priorityList);


                    // priorityList
                    //     .where((el) =>
                    //         el['delivery_loc_id'] == widget.delivery_loc_id)
                    //     .first['priority_no'] = 1;
                    showDialog(
                        context: context,
                        builder: (BuildContext context) =>
                            AlertDialog(
                                // backgroundColor: Colors.grey,
                                content: StatefulBuilder(
                                    // You need this, notice the parameters below:
                                    builder: (BuildContext context,
                                        StateSetter setState) {
                                  return SizedBox(
                                    width: 450,
                                    height: 490,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        const Image(
                                          image: AssetImage('assets/city.jpg'),
                                        ),
                                        const Text(
                                          "Prioritize Location",
                                          style: TextStyle(
                                              fontSize: 18,
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        const SizedBox(
                                          height: 20,
                                        ),
                                        const Padding(
                                            padding: EdgeInsets.fromLTRB(
                                                20, 10, 10, 30),
                                            child: Center(
                                              child: Text(
                                                  'This location will be prioritized to the top'),
                                            )),
                                        InkWell(
                                          onTap: () async {
                                           widget.viaLocations?.removeAt(widget.index);
                                            widget.viaLocations?.forEach((v) {
                                              priorityList.add({
                                                "delivery_loc_id": v.tmsLocId, "priority_no": j
                                              });
                                              j++;

                                            });
                                           // print('bbbbbbbbbbbbbbbbbbbbbbbbbb');
                                            //print(priorityList);
                                            var res = await ShipmentService()
                                                .prioritize(
                                              widget.tms_shp_id,
                                              priorityList,

                                            );
                                           // print('ccccccccccccccccccccccccccc');
                                            //print(priorityList);

                                            widget.callback();
                                            if (res) {
                                              Navigator.of(context).pop();
                                           //   print(res);
                                            }
                                          },
                                          child: const CircleAvatar(
                                            radius: 50,

                                            child: Center(
                                              child: Text(
                                                'OK',
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 22),
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  );
                                }),
                              ),
                            );
                  }
                },
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                icon: Icons.arrow_circle_up_outlined,
                label: 'Prioritize',
              ),
            )
          ],
        ),
        child: GestureDetector(
          onLongPress: widget.enabled
              ? widget.longPress
              : () {
                  //print(widget.isStarted);
                },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Row(
                  children: [
                    VerticalDivider(
                      barColor: widget.verticalBarColor,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    ColorFiltered(
                      colorFilter: widget.enabled
                          ? const ColorFilter.srgbToLinearGamma()
                          : const ColorFilter.matrix(<double>[
                              0.2126,
                              0.7152,
                              0.0722,
                              0,
                              0,
                              0.2126,
                              0.7152,
                              0.0722,
                              0,
                              0,
                              0.2126,
                              0.7152,
                              0.0722,
                              0,
                              0,
                              0,
                              0,
                              0,
                              1,
                              0,
                            ]),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 2.9/4,
                            child: Wrap(
                              children: [
                                Text(
                                  AppLocalizations.of(context)!
                                          .translate('FROM') +
                                      ": ",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.black,
                                  ),
                                ),
                                Text(
                                  widget.fromLoc ?? '-',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppLocalizations.of(context)!.translate('TO') +
                                    ": ",
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                widget.toLoc ?? '-',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Row(
                            children: [
                              Text(
                                AppLocalizations.of(context)!
                                        .translate('UNLOAD') +
                                    " : ",
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                widget.unLoad ?? '-',
                                style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold),
                              ),
                              if (widget.isSkipped)
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.orange,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Padding(
                                    padding: EdgeInsets.all(2.0),
                                    child: Text('Skipped',
                                        style: TextStyle(
                                            fontSize: 9, color: Colors.white)),
                                  ),
                                )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              CircleAvatar(
                  radius: 17,
                  backgroundColor: Colors.black,
                  child: IconButton(onPressed: (){
                   // _deleteItem(widget.delivery_loc_id.toString());
                  }, icon: const Icon(Icons.call, color: Colors.white, size: 17,))),
            ],
          ),
        ),
      );

  }
}

class VerticalDivider extends StatelessWidget {
  final Color barColor;

  const VerticalDivider({required this.barColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.0,
      width: 4.0,
      color: barColor,
    );
  }
}
