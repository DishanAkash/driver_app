// import 'package:e_driver/services/auth_service.dart';
// import 'package:e_driver/services/localization_service.dart';
// import 'package:e_driver/services/shared_preferances_service.dart';
// import 'package:e_driver/settings/config.dart';
// import 'package:e_driver/shared_widgets/label_with_heading_subheading.dart';
// import 'package:e_driver/shared_widgets/rectangular_button.dart';
// import 'package:e_driver/shared_widgets/text_field_with_heading_image.dart';
// import 'package:flutter/material.dart';
//
// class SignIn extends StatefulWidget {
//   @override
//   State<SignIn> createState() => _SignInState();
// }
//
// class _SignInState extends State<SignIn> {
//   TextEditingController serverIpController = TextEditingController();
//   TextEditingController phoneNumberController = TextEditingController();
//
//   @override
//   void initState() {
//     validateUser();
//     serverIpController.text = 'uat-ntms.smartlogix.lk';
//     super.initState();
//   }
//
//   validateUser() async {
//     var res = await AuthService().isLogged();
//     if (res) {
//       Navigator.popAndPushNamed(context, '/home');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//     final _formKey = GlobalKey<FormState>();
//
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Container(
//           color: Colors.white,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               SizedBox(
//                 height: 30,
//               ),
//               Image(
//                 image: AssetImage('assets/login_truck.gif'),
//                 height: height / 2.5,
//                 width: width,
//               ),
//               Container(
//                 margin: EdgeInsets.fromLTRB(20, 15, 20, 15),
//                 width: width,
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     LabelWithHeadingSubHeading(
//                         heading: AppLocalizations.of(context)!
//                             .translate('lets_drive'),
//                         subHeading: AppLocalizations.of(context)!
//                             .translate('enter_mobile_number')),
//                     SizedBox(
//                       height: 30,
//                     ),
//                     TextFormField(
//                       enabled: false,
//                       decoration: InputDecoration(
//                         prefixIcon: const Padding(
//                           padding: EdgeInsets.only(
//                             left: 8,
//                             right: 8,
//                           ),
//                           child: SizedBox(
//                             height: 30,
//                             width: 40,
//                             child: Image(
//                               image: AssetImage('assets/ip.png'),
//                               height: 30,
//                               width: 40,
//                             ),
//                           ),
//                         ),
//                         hintText: AppLocalizations.of(context)!
//                             .translate('enter_server_ip_number'),
//                         border: const OutlineInputBorder(
//                             borderRadius: BorderRadius.all(Radius.circular(0))),
//                       ),
//                       controller: serverIpController,
//                       keyboardType: TextInputType.text,
//                       style: const TextStyle(fontSize: 16, height: 1),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return AppLocalizations.of(context)!
//                               .translate('server_ip_is_required');
//                         }
//                         return null;
//                       },
//                     ),
//                     // TextFieldWithHeadingImage(
//                     //   hint: AppLocalizations.of(context)!
//                     //       .translate('enter_server_ip_number'),
//                     //
//                     //   controller: serverIpController,
//                     //   keyboardType: TextInputType.text,
//                     //   validator: (value) {
//                     //     if (value == null || value.isEmpty) {
//                     //       return AppLocalizations.of(context)!
//                     //           .translate('server_ip_is_required');
//                     //     }
//                     //     return null;
//                     //   },
//                     //   imageWidth: 40,
//                     //   imageHeight: 30,
//                     //   imageLoc: 'assets/ip.png',
//                     //   textFieldWidth: (width - 40),
//                     //  // initValue: 'uat-ntms.smartlogix.lk',
//                     // ),
//                     SizedBox(
//                       height: 20,
//                     ),
//                     TextFieldWithHeadingImage(
//                       hint: AppLocalizations.of(context)!
//                           .translate('enter_your_mobile_number'),
//                       controller: phoneNumberController,
//                       keyboardType: TextInputType.phone,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return AppLocalizations.of(context)!
//                               .translate('mobile_number_is_required');
//                         }
//                         return null;
//                       },
//                       imageWidth: 40,
//                       imageHeight: 50,
//                       imageLoc: 'assets/sl_flag.png',
//                       textFieldWidth: (width - 40),
//                    //   initValue: "",
//                     ),
//                     SizedBox(
//                       height: 35,
//                     ),
//                     RectangularButton(
//                       text: AppLocalizations.of(context)!
//                           .translate('request_code'),
//                       buttonSize: Size(width - 40, 50),
//                       fontSize: 16,
//                       action: () async {
//                         await SharedPreferances()
//                             .addString(Config.apiBase, serverIpController.text);
//                         var res = await AuthService()
//                             .signin(phoneNumberController.text);
//                         if (res) {
//                           Navigator.pushReplacementNamed(
//                               context, "/otpVerification");
//                         }
//                       },
//                       backgroundColor: Color(0xFF77BED2),
//                       foregroundColor: Colors.white,
//                     )
//                   ],
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
