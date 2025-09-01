// import 'package:e_driver/shared_widgets/alert_views/shipment_status_change_alert.dart';
// import 'package:flutter/material.dart';
//
// import '../../models/shpment.dart';
// import '../../services/localization_service.dart';
// import '../../services/shipment_service.dart';
// import '../../shared_widgets/rectangular_button.dart';
// import '../../widgets/sql_helper.dart';
//
// class PopUp extends StatefulWidget {
//
//   final String shipment_Id;
//
//
//   const PopUp(
//       {
//         required this.shipment_Id,}
//        );
//
//   @override
//   State<PopUp> createState() => _PopUpState();
// }
//
// class _PopUpState extends State<PopUp> {
//   void _deleteItems(String? shipmentNo) async {
//     await SQLHelper.deleteItems(shipmentNo!);
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     return AlertDialog(
//       // backgroundColor: Colors.grey,
//       content: Container(
//         width: 450,
//         height: 490,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             const Image(
//               image: AssetImage('assets/shipment_start.png'),
//               height: 200,
//             ),
//
//             const SizedBox(
//               height: 40,
//             ),
//
//             // Spacer(),
//             const Text(
//               'Are you sure Do you want complete',
//               style: TextStyle(
//                   fontSize: 18,
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(
//               height: 80,
//             ),
//             Padding(
//               padding: EdgeInsets.only(left: 50),
//               child: Row(
//                 children: [
//                   RectangularButton(
//                     text: "Yes",
//                     buttonSize: Size(width - 350, 46),
//                     fontSize: 16,
//                     action: () async {
//                       print('yes');
//                     //  _deleteItems(widget.shipment_Id);
//                       Navigator.of(context).pop();
//
//                     },
//                     backgroundColor: const Color(0xFF77BED2),
//                     foregroundColor: Colors.white,
//                   ),
//                   const SizedBox(
//                     width: 20,
//                   ),
//                   RectangularButton(
//                     text: "No",
//                     buttonSize: Size(width - 350, 46),
//                     fontSize: 16,
//                     action: () async {
//                       Navigator.of(context).pop();
//                     },
//                     backgroundColor: Color(0xFFE50A33),
//                     foregroundColor: Colors.white,
//                   ),
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
//   bool isIn(time) {
//     return time == null || time == 'N/A';
//   }
//
//   bool isBothCompleted(time) {
//     return time != null && time != 'N/A';
//   }
// }
