import 'package:e_driver/screens/offline/offline_take_image.dart';
import 'package:e_driver/widgets/sql_helper.dart';
import 'package:flutter/material.dart';

class OfflineLocationChangeDialog extends StatefulWidget {
  final String headingMsg;
  final String descriptionMsg;
  final String btnTitle;
  final Color iconColor;
  final Color buttonColor;
  final String shipmentId;
  final String tms_shp_delivery_loc_id;
  final String location;
  final Function(bool) whenDone;

  const OfflineLocationChangeDialog(
      {required this.headingMsg,
      required this.descriptionMsg,
      required this.btnTitle,
      required this.iconColor,
      required this.buttonColor,
      required this.shipmentId,
      required this.whenDone,
      required this.tms_shp_delivery_loc_id,
      required this.location});

  @override
  State<OfflineLocationChangeDialog> createState() =>
      _OfflineLocationChangeDialogState();
}

class _OfflineLocationChangeDialogState
    extends State<OfflineLocationChangeDialog> {
  Future<void> _updateItemLocINTime(String id) async {
    await SQLHelper.updateLocationInTime(id);
    // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //   content: Text('Successfully Update!'),
    // ));
  }

  Future<void> _updateStatus(String id) async {
    await SQLHelper.updateStatus(id);
    // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //   content: Text('Successfully Update!'),
    // ));
  }
  Future<void> _updateLocationStatus(String id) async {
    await SQLHelper.updateLocationStatus(id);
    // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //   content: Text('Successfully Update!'),
    // ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content:SizedBox(
        height: 500,
      child:Column(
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
                fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold),
          ),
          Text(
            widget.location,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 10, color: Colors.black, fontWeight: FontWeight.bold),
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
          GestureDetector(
            onTap: () {
              _updateItemLocINTime(widget.tms_shp_delivery_loc_id);
              _updateStatus(widget.tms_shp_delivery_loc_id);
              _updateLocationStatus(widget.tms_shp_delivery_loc_id);
              Navigator.of(context).pop();
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ImageItem(
                          locCode: widget.tms_shp_delivery_loc_id,
                          shipmentId: widget.shipmentId,
                        )),
              ).then((value) {
                if(value ?? false){
                  widget.whenDone(value);
                }
              });
            },
            child: CircleAvatar(
              backgroundColor: widget.buttonColor,
              radius: 50,
              child: Center(
                child: Text(
                  widget.btnTitle,
                  style: const TextStyle(color: Colors.white, fontSize: 22),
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
