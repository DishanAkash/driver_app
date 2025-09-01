import 'package:e_driver/screens/type_link.screen.dart';
import 'package:e_driver/services/auth_service.dart';
import 'package:e_driver/services/check_internet_connection_provider.dart';
import 'package:e_driver/services/loading_service.dart';
import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/services/shared_preferances_service.dart';
import 'package:e_driver/settings/config.dart';
import 'package:e_driver/shared_widgets/label_with_heading_subheading.dart';
import 'package:e_driver/shared_widgets/rectangular_button.dart';
import 'package:e_driver/shared_widgets/text_field_with_heading_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInWithPassword extends StatefulWidget {
  @override
  State<SignInWithPassword> createState() => _SignInWithPasswordState();
}

class _SignInWithPasswordState extends State<SignInWithPassword> {
  TextEditingController serverIpController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
 // CheckInternet? _checkInternet;

  @override
  void initState() {
   // _checkInternet = Provider.of<CheckInternet>(context, listen: false);
 //   _checkInternet?.checkRealtimeConnection();
    validateUser();
    getBaseUrl();
    super.initState();

    //serverIpController.text = 'mapp.smartlogix.lk'
    // uat-ntms.smartlogix.lk;
  }

  getBaseUrl() async {
    final prefs = await SharedPreferences.getInstance();
    String? baseUrl = prefs.getString('baseUrl');
    serverIpController.text = baseUrl ?? '';
  }

  validateUser() async {
    var res = await AuthService().isLogged();
    if (res) {
      Navigator.popAndPushNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    final _formKey = GlobalKey<FormState>();
    return Scaffold(
      body:
      // Consumer<CheckInternet>(builder: (context, provider, child) {
      //   if (provider.status == "Offline") {
      //     return Column(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         crossAxisAlignment: CrossAxisAlignment.center,
      //         children: [
      //           Image(
      //             image: AssetImage('assets/no_internet.gif'),
      //             height: height / 2.5,
      //             width: width,
      //           ),
      //         ]);
      //   }
      //   return
          SingleChildScrollView(
          child: Container(
            color: Colors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 10,
                ),
                Image(
                  image: const AssetImage('assets/lorry.png'),
                  height: height / 2.5,
                  width: width,
                ),
                // Image(
                //   image: AssetImage('assets/c_logo.png'),
                //   width: width-300,
                // ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                  width: width,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LabelWithHeadingSubHeading(
                          heading: AppLocalizations.of(context)!
                              .translate('lets_drive'),
                          subHeading: AppLocalizations.of(context)!
                              .translate('enter_mobile_number')),
                      const SizedBox(
                        height: 30,
                      ),
                      TextFormField(
                        enabled: false,
                        decoration: InputDecoration(
                          prefixIcon: const Padding(
                            padding: EdgeInsets.only(
                              left: 8,
                              right: 8,
                            ),
                            child: SizedBox(
                              height: 30,
                              width: 40,
                              child: Image(
                                image: AssetImage('assets/ip.png'),
                                height: 30,
                                width: 40,
                              ),
                            ),
                          ),
                          hintText: AppLocalizations.of(context)!
                              .translate('enter_server_ip_number'),
                          border: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(0))),
                        ),
                        controller: serverIpController,
                        keyboardType: TextInputType.text,
                        style: const TextStyle(fontSize: 16, height: 1),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)!
                                .translate('server_ip_is_required');
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TextFieldWithHeadingImage(
                        hint: AppLocalizations.of(context)!
                            .translate('enter_your_mobile_number'),
                        controller: phoneNumberController,
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)!
                                .translate('mobile_number_is_required');
                          }
                          return null;
                        },
                        imageWidth: 40,
                        imageHeight: 50,
                        imageLoc: 'assets/sl_flag.png',
                        textFieldWidth: (width - 40),
                        // initValue: "",
                      ),
                      const SizedBox(
                        height: 20,
                      ),

                      TextFormField(
                        obscureText: true,
                        decoration: const InputDecoration(
                          prefixIcon: Padding(
                            padding: EdgeInsets.only(
                              left: 8,
                              right: 8,
                            ),
                            child: SizedBox(
                              height: 30,
                              width: 40,
                              child: Image(
                                image: AssetImage('assets/pwd.png'),
                                height: 50,
                                width: 40,
                              ),
                            ),
                          ),
                          hintText: 'Password',
                          border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(0))),
                        ),
                        controller: passwordController,
                        keyboardType: TextInputType.text,
                        style: const TextStyle(fontSize: 16, height: 1),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Password required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 35,
                      ),
                      RectangularButton(
                        text: 'Sign In',
                        buttonSize: Size(width - 40, 50),
                        fontSize: 16,
                        action: () async {
                          await SharedPreferances().addString(
                              Config.apiBase, serverIpController.text);
                          var res = await AuthService().signinwithPassword(
                              phoneNumberController.text,
                              passwordController.text);
                          if (res) {
                            Navigator.pushReplacementNamed(
                                context, "/selectType");
                          }
                        },
                        backgroundColor: Color(0xFF77BED2),
                        foregroundColor: Colors.white,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const TypeLink()));
                        },
                        child: Container(
                          alignment: Alignment.center,
                          // color: Theme.of(context).primaryColor,
                           height: 50.0,
                          child: const Text(
                            'Do you want to Change Link? click here',
                            style: TextStyle(
                                color: Colors.black38,
                                fontSize: 15.0,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
      }

  }

