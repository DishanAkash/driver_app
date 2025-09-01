import 'package:e_driver/models/shpment.dart';
import 'package:e_driver/screens/offline/popup.dart';
import 'package:e_driver/services/auth_service.dart';
import 'package:e_driver/services/shipment_service.dart';
import 'package:e_driver/shared_widgets/rectangular_button.dart';
import 'package:e_driver/widgets/sql_helper.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math; // import this

// class ShipmentStatusChangeDialog extends StatelessWidget {
//   final String headingMsg;
//   final String descriptionMsg;
//   final String btnTitle;
//   final bool isTripStartStatus;
//   final String shipmentId;
//   final VoidCallback callback;
//   final String jobNo;
//
//   const ShipmentStatusChangeDialog(
//       {required this.headingMsg,
//       required this.descriptionMsg,
//       required this.btnTitle,
//       required this.isTripStartStatus,
//       required this.shipmentId,
//       required this.callback,
//       required this.jobNo});
//
//   void _deleteItems(String? shipmentNo) async {
//     await SQLHelper.deleteItems(shipmentNo!);
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       // backgroundColor: Colors.grey,
//       content: Container(
//         width: 450,
//         height: 490,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             if (isTripStartStatus) ...[
//               const Image(
//                 image: AssetImage('assets/shipment_start.png'),
//                 height: 200,
//               ),
//             ] else ...[
//               const Image(
//                 image: AssetImage('assets/shipment_end.png'),
//                 height: 200,
//               ),
//             ],
//             Spacer(),
//             Text(
//               headingMsg,
//               style: const TextStyle(
//                   fontSize: 18,
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold),
//             ),
//             Text(
//               jobNo,
//               style: const TextStyle(
//                   fontSize: 12,
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(
//               height: 20,
//             ),
//             Text(
//               descriptionMsg,
//               style: const TextStyle(fontSize: 15, color: Colors.grey),
//               textAlign: TextAlign.center,
//             ),
//             const Spacer(),
//             InkWell(
//               onTap: () async {
//
//                 var res = await ShipmentService()
//                     .shipmentStartEnd(shipmentId, isTripStartStatus);
//                 callback();
//                 if (res) {
//                   Navigator.of(context).pop();
//                 }
//                 if(btnTitle=='End'){
//                   _deleteItems(shipmentId);
//                   //print('yes');
//                   // showDialog(
//                   //     context: context,
//                   //     builder: (BuildContext context) =>
//                   // PopUp(
//                   //     shipment_Id:shipmentId
//                   // ));
//                 }else if (btnTitle=='Start'){
//                  // _addItem();
//                 }
//
//               },
//               child: Container(
//                 height: 160,
//                 width: 160,
//                 decoration: BoxDecoration(
//                     color: isTripStartStatus
//                         ? Colors.green.shade900
//                         : Colors.red.shade900,
//                     shape: BoxShape.circle),
//                 child: Center(
//                   child: Text(
//                     btnTitle,
//                     style: TextStyle(color: Colors.white, fontSize: 22),
//                   ),
//                 ),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }


class ShipmentStatusChangeDialog extends StatefulWidget {
  final String headingMsg;
  final String descriptionMsg;
  final String btnTitle;
  final bool isTripStartStatus;
  final String shipmentId;
  final VoidCallback callback;
  final String jobNo;

  const ShipmentStatusChangeDialog(
      {required this.headingMsg,
      required this.descriptionMsg,
      required this.btnTitle,
      required this.isTripStartStatus,
      required this.shipmentId,
      required this.callback,
      required this.jobNo});

  @override
  State<ShipmentStatusChangeDialog> createState() => _ShipmentStatusChangeDialogState();
}

class _ShipmentStatusChangeDialogState extends State<ShipmentStatusChangeDialog> {
  Shipment? shipment;
  Future<void> _addItem() async {
    shipment?.data?.viaLocations?.forEach((element) async {
      await SQLHelper.createItem(
          element.tmsShpId.toString(), element.tmsSvlEntLocName.toString(),
          element.tmsLocId.toString());

      // print(element);
    });

  }
    void _deleteItems(String? shipmentNo) async {
    await SQLHelper.deleteItems(shipmentNo!);
  }

  @override
  void initState() {
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      // backgroundColor: Colors.grey,
      content: Container(
        width: 450,
        height: 490,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (widget.isTripStartStatus) ...[
              const Image(
                image: AssetImage('assets/shipment_start.png'),
                height: 200,
              ),
            ] else ...[
              const Image(
                image: AssetImage('assets/shipment_end.png'),
                height: 200,
              ),
            ],
            Spacer(),
            Text(
              widget.headingMsg,
              style: const TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
            Text(
              widget.jobNo,
              style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              widget.descriptionMsg,
              style: const TextStyle(fontSize: 15, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            InkWell(
              onTap: () async {

                var res = await ShipmentService()
                    .shipmentStartEnd(widget.shipmentId, widget.isTripStartStatus);
                widget.callback();
                if (res) {
                  Navigator.of(context).pop();
                }
                if(widget.btnTitle=='End'){
                  _deleteItems(widget.shipmentId);
                  //print('yes');
                  // showDialog(
                  //     context: context,
                  //     builder: (BuildContext context) =>
                  // PopUp(
                  //     shipment_Id:shipmentId
                  // ));
                }else if (widget.btnTitle=='Start'){
              //    _addItem();
                  print('start');
                }

              },
              child: Container(
                height: 160,
                width: 160,
                decoration: BoxDecoration(
                    color: widget.isTripStartStatus
                        ? Colors.green.shade900
                        : Colors.red.shade900,
                    shape: BoxShape.circle),
                child: Center(
                  child: Text(
                   widget. btnTitle,
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
