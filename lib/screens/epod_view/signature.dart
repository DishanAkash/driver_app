import 'package:e_driver/services/loading_service.dart';
import 'package:e_driver/services/shipment_service.dart';
import 'package:e_driver/settings/constants.dart';
import 'package:e_driver/shared_widgets/rectangular_button.dart';
import 'package:flutter/material.dart';
import 'package:signature/signature.dart';

class SignatureView extends StatefulWidget {
  final String shipmentId;
  final String locId;
  final Function callback;

  SignatureView(
      {required this.shipmentId, required this.locId, required this.callback});

  @override
  _SignatureViewState createState() => _SignatureViewState();
}

class _SignatureViewState extends State<SignatureView> {
  final SignatureController _controller = SignatureController(
    penStrokeWidth: 5,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Signature"),
        backgroundColor: mainAppColor,
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.black,
                width: 1,
              ),
            ),
            child: Signature(
              controller: _controller,
              width: width,
              height: 300,
              backgroundColor: Colors.white,
            ),
          ),
          const SizedBox(
            height: 25,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(4.0),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 0.8,
                        blurRadius: 10,
                        offset: const Offset(0, 1),
                      )
                    ]),
                child: TextButton(
                  onPressed: () {
                    _controller.clear();
                  },
                  child: const Icon(Icons.replay_circle_filled_rounded),
                  style: ButtonStyle(
                    minimumSize: MaterialStateProperty.all<Size>(Size(60, 46)),
                    foregroundColor:
                        MaterialStateProperty.all<Color>(Colors.white),
                    backgroundColor:
                        MaterialStateProperty.all<Color>(Colors.black),
                    textStyle: MaterialStateProperty.all<TextStyle>(
                      const TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
              RectangularButton(
                text: "Done",
                buttonSize: Size(width - 140, 46),
                fontSize: 16,
                action: () async {
                  if (_controller.isNotEmpty) {
                    var res = await ShipmentService().savesignature(
                        widget.shipmentId,
                        widget.locId,
                        await _controller.toPngBytes());
                    if (res) {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                      widget.callback();
                    }
                    print(_controller.toPngBytes());
                  } else {
                    LoadingService().showToast(msg: 'Please add a signature');
                  }
                },
                backgroundColor: const Color(0xFF77BED2),
                foregroundColor: Colors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
