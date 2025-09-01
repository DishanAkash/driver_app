import 'package:e_driver/services/auth_service.dart';
import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/shared_widgets/label_with_heading_subheading.dart';
import 'package:e_driver/shared_widgets/rectangular_button.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OTPVerification extends StatelessWidget {
  final TextEditingController otpTextEditingController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    final _formKey = GlobalKey<FormState>();

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 40,
              ),
              Image(
                image: AssetImage('assets/otp_image.png'),
                height: height / 2.4,
                width: width / 1.3,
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
                            .translate('almost_there'),
                        subHeading: AppLocalizations.of(context)!
                            .translate('enter_code_sent_to_mobile')),
                    SizedBox(
                      height: 40,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(0),
                      child: Center(
                        child: PinCodeTextField(
                          length: 6,
                          obscureText: false,
                          animationType: AnimationType.fade,
                          pinTheme: PinTheme(
                            activeColor: Colors.black,
                            selectedFillColor: Colors.white,
                            inactiveFillColor: Colors.white,
                            inactiveColor: Colors.black,
                            shape: PinCodeFieldShape.box,
                            borderRadius: BorderRadius.circular(5),
                            errorBorderColor: Colors.red,
                            borderWidth: 1,
                            fieldHeight: 50,
                            fieldWidth: 50,
                            activeFillColor: Colors.white,
                          ),
                          animationDuration: const Duration(milliseconds: 300),
                          backgroundColor: Colors.white,
                          enableActiveFill: true,
                          controller: otpTextEditingController,
                          onCompleted: (v) {
                            debugPrint("Completed");
                          },
                          onChanged: (value) {
                            debugPrint(value);
                          },
                          beforeTextPaste: (text) {
                            return true;
                          },
                          appContext: context,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    RectangularButton(
                      text: AppLocalizations.of(context)!.translate('get_in'),
                      buttonSize: Size(width - 40, 50),
                      fontSize: 16,
                      action: () async {
                        var res = await AuthService()
                            .otpVerification(otpTextEditingController.text);
                        if (res) {
                          Navigator.pushReplacementNamed(
                              context, "/selectType");
                        }
                      },
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(AppLocalizations.of(context)!
                            .translate('did_not_receive_code')),
                        TextButton(
                          onPressed: () {},
                          child: Text(AppLocalizations.of(context)!
                              .translate('resend')),
                          style: ButtonStyle(
                              foregroundColor: MaterialStateProperty.all<Color>(
                            Colors.orange,
                          )),
                        )
                      ],
                    ),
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
