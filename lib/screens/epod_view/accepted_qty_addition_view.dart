import 'package:e_driver/services/loading_service.dart';
import 'package:e_driver/services/shipment_service.dart';
import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/settings/constants.dart';
import 'package:e_driver/shared_widgets/rectangular_button.dart';
import 'package:e_driver/shared_widgets/text_field_with_underline_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class AcceptedQtyAdditionView extends StatefulWidget {
  final String idOrderEntry;
  final String qty;
  final String aceeptedQty;
  final Function callback;
  AcceptedQtyAdditionView(
      {required this.idOrderEntry,
      required this.qty,
      required this.callback,
      required this.aceeptedQty});

  @override
  State<AcceptedQtyAdditionView> createState() =>
      _AcceptedQtyAdditionViewState();
}

class _AcceptedQtyAdditionViewState extends State<AcceptedQtyAdditionView> {
  TextEditingController acceptedQtyController = TextEditingController();
  TextEditingController notesController = TextEditingController();
  var reasonValue = 'Damage';

  @override
  void initState() {
    setState(() {
      acceptedQtyController.text = widget.aceeptedQty;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return MaterialApp(
        theme: ThemeData(scaffoldBackgroundColor: Colors.white),
        home: Scaffold(
          appBar: AppBar(
            title: Text(AppLocalizations.of(context)!
                .translate('item_detail_description')),
            backgroundColor: mainAppColor,
          ),
          body: Container(
            padding: const EdgeInsets.fromLTRB(0, 25, 0, 0),
            color: Colors.white,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextFieldWithTopHeading(
                      controller: acceptedQtyController,
                      heading: AppLocalizations.of(context)!
                          .translate('accepted_quantity'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppLocalizations.of(context)!
                              .translate('accepted_quantity_required');
                        }
                        return null;
                      },
                      keyboardType: TextInputType.number,
                      hintText: AppLocalizations.of(context)!
                          .translate('enter_accepted_qty')),
                  // TextFieldWithTopHeading(
                  // controller: notesController,
                  // heading: AppLocalizations.of(context)!
                  //     .translate('damage_reason'),
                  // validator: (value) {
                  //   if (value == null || value.isEmpty) {
                  //     return AppLocalizations.of(context)!
                  //         .translate('damage_reason_required');
                  //   }
                  //   return null;
                  // },
                  // keyboardType: TextInputType.name,
                  // hintText: AppLocalizations.of(context)!
                  //     .translate('enter_damage_reason')),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(30, 15, 30, 20),
                    child: DropdownButton<String>(
                      value: reasonValue,
                      isExpanded: true,
                      icon: const Icon(Icons.arrow_downward),
                      elevation: 16,
                      underline: Container(
                        height: 1,
                        color: Colors.black,
                      ),
                      onChanged: (String? newValue) {
                        setState(() {
                          reasonValue = newValue!;
                        });
                      },
                      items: <String>['Damage', 'Item Sort', 'Other']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                    ),
                  ),
                  SizedBox(
                    height: 40,
                  ),
                  RectangularButton(
                    text: AppLocalizations.of(context)!.translate('done'),
                    buttonSize: Size(width - 120, 46),
                    fontSize: 16,
                    action: () async {
                      if (acceptedQtyController.text == '' ||
                          acceptedQtyController.text == null ||
                          int.parse(widget.qty) <
                              int.parse(acceptedQtyController.text) ||
                          1 > int.parse(acceptedQtyController.text)) {
                        LoadingService().showToast(
                            msg: 'Invalid Accepted Qty.',
                            toastPosition: EasyLoadingToastPosition.top);
                      } else {
                        var res = await ShipmentService().orderItemUpdate(
                            widget.idOrderEntry,
                            acceptedQtyController.text,
                            reasonValue);
                        if (res) {
                          widget.callback();
                          Navigator.of(context).pop();
                        }
                      }
                    },
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}

class TextFieldWithTopHeading extends StatelessWidget {
  final TextEditingController controller;
  final String heading;
  final String hintText;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;

  const TextFieldWithTopHeading(
      {required this.controller,
      required this.heading,
      required this.validator,
      required this.hintText,
      required this.keyboardType});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(30, 15, 30, 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: TextStyle(
              fontSize: 16.0,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          TextFieldWithUnderlineBorder(
            controller: controller,
            hint: hintText,
            keyboardType: keyboardType,
            validator: validator,
          ),
        ],
      ),
    );
  }
}
