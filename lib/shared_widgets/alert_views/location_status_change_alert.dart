import 'package:e_driver/screens/qr_scan.dart';
import 'package:e_driver/services/loading_service.dart';
import 'package:e_driver/services/shipment_service.dart';
import 'package:e_driver/shared_widgets/rectangular_button.dart';
import 'package:e_driver/widgets/sql_helper.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:provider/provider.dart';

import '../../services/check_internet_connection_provider.dart'; // import this

class LocationStatusChangeDialog extends StatefulWidget {
  final String headingMsg;
  final String descriptionMsg;
  final String btnTitle;
  final Color iconColor;
  final Color buttonColor;
  final bool isIn;
  final String shipmentId;
  final String tms_shp_delivery_loc;
  final VoidCallback callback;
  final bool isQrAvailable;
  final int signature_added;
  final String location;

  const LocationStatusChangeDialog(
      {required this.headingMsg,
      required this.descriptionMsg,
      required this.btnTitle,
      required this.iconColor,
      required this.buttonColor,
      required this.isIn,
      required this.shipmentId,
      required this.tms_shp_delivery_loc,
      required this.callback,
      required this.isQrAvailable,
      required this.signature_added,
      required this.location});

  @override
  State<LocationStatusChangeDialog> createState() =>
      _LocationStatusChangeDialogState();
}

class _LocationStatusChangeDialogState extends State<LocationStatusChangeDialog> {
  // CheckInternet? _checkInternet;
  @override
  void initState() {
    super.initState();
  }

  void _deleteItem(String id) async {
    await SQLHelper.deleteItem(id);
  }

  @override
  Widget build(BuildContext context) {
    return  AlertDialog(

        content:SizedBox(
          height: 500,
          child: Column(
          children: [
            const Image(
              image: AssetImage('assets/city.jpg'),
              // width: 94,
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              widget.headingMsg,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
            Text(
              widget.location,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 10,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              widget.descriptionMsg,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, color: Colors.grey),
            ),
            const SizedBox(
              height: 20,
            ),
            widget.isQrAvailable
                ? InkWell(
              onTap: () async {
                if (widget.signature_added == 0 && !widget.isIn) {
                  LoadingService().showToast(
                      msg: 'Please add signature before proceed.');
                } else {
                  // Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //         builder: (context) =>
                  //             QRScan(callback: locationInOutQR)));
                }
              },
              child: CircleAvatar(
                backgroundColor: widget.buttonColor,
                child: Center(
                  child: Text(
                    widget.btnTitle + ' - QR',
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
              ),
            )
                : InkWell(
              onTap: () async {
                if (widget.signature_added == 0 && !widget.isIn) {
                  LoadingService().showToast(
                      msg: 'Please add signature before proceed.');
                } else {
                  var res = await ShipmentService().shipmentLocationInOut(
                      widget.shipmentId,
                      widget.tms_shp_delivery_loc,
                      widget.isIn);
                  widget.callback();
                  if (res) {
                    Navigator.of(context).pop();
                  }

                  if (widget.btnTitle == 'Out') {
                    print('delete');
                    _deleteItem(widget.tms_shp_delivery_loc);
                  }
                }
              },
              child: CircleAvatar(
                backgroundColor: widget.buttonColor,
                radius: 50,
                child: Center(
                  child: Text(
                    widget.btnTitle,
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
              ),
            ),
          ],
        ), )


    );
  }

  locationInOutQR(qr) async {
    try {
      var res = await ShipmentService().shipmentLocationInOut(
          widget.shipmentId, widget.tms_shp_delivery_loc, widget.isIn,
          qr: qr);
      widget.callback();
      if (res) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      LoadingService().stopLoading();
      LoadingService().showToast(msg: 'Location in error.');
    }
  }
}
