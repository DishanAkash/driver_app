import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/shared_widgets/label_with_heading_subheading.dart';
import 'package:e_driver/shared_widgets/rectangular_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/check_internet_connection_provider.dart';

class SelectTypeScreen extends StatefulWidget {
  @override
  State<SelectTypeScreen> createState() => _SelectTypeScreenState();
}

class _SelectTypeScreenState extends State<SelectTypeScreen> {
  TextEditingController serverIpController = TextEditingController();

  TextEditingController phoneNumberController = TextEditingController();


  //CheckInternet? _checkInternet;

  @override
  void initState() {
  //  _checkInternet = Provider.of<CheckInternet>(context, listen: false);
  //  _checkInternet?.checkRealtimeConnection();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return
      // Consumer<CheckInternet>(builder: (context, provider, child) {
      // if (provider.status == "Offline") {
      //   //Navigator.pop(context);
      //   return  Image(
      //     image: AssetImage('assets/no_internet.gif'),
      //     height: 2.5,
      //     width: 2.5,
      //   );
      // }
      //   return
          Scaffold(
          body: SingleChildScrollView(
            child: Container(
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 60,
                  ),
                  Image(
                    image: AssetImage('assets/customer_type.png'),
                    height: height / 2.4,
                    width: width / 1,
                  ),
                  Container(
                    margin: EdgeInsets.fromLTRB(20, 5, 20, 15),
                    width: width,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LabelWithHeadingSubHeading(
                            heading: AppLocalizations.of(context)!
                                .translate('who_are_you'),
                            subHeading: AppLocalizations.of(context)!
                                .translate('please_select_your_type')),
                        SizedBox(
                          height: 40,
                        ),
                        RectangularButton(
                          text: AppLocalizations.of(context)!
                              .translate('im_vehicle_owner'),
                          buttonSize: Size(width - 40, 50),
                          fontSize: 16,
                          action: () {
                            // Navigator.pushNamed(context, '/home');
                          },
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        RectangularButton(
                          text:
                              AppLocalizations.of(context)!.translate('im_driver'),
                          buttonSize: Size(width - 40, 50),
                          fontSize: 16,
                          action: () {
                            Navigator.pushNamed(context, '/home');
                          },
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      }

  }

