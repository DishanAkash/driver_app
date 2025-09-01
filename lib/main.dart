import 'package:e_driver/screens/bottom_tab_bar.dart';
import 'package:e_driver/screens/epod_view/epod_view.dart';
import 'package:e_driver/screens/otp_verification.dart';
import 'package:e_driver/screens/pending_jobs.dart';
import 'package:e_driver/screens/select_type_screen.dart';
import 'package:e_driver/screens/signin.dart';
import 'package:e_driver/screens/signin_with_password.dart';
import 'package:e_driver/services/check_internet_connection_provider.dart';
import 'package:e_driver/services/localization_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

 void main() async{
   WidgetsFlutterBinding.ensureInitialized();
   await Firebase.initializeApp();
  runApp(
 MyApp());
 }

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: MaterialApp(
          initialRoute: '/signinwithpassword',
          routes: {
            '/home': (context) => BottomTabBarHomeScreen(),
            // '/signin': (context) => SignIn(),
            '/signinwithpassword': (context) => SignInWithPassword(),
            '/otpVerification': (context) => OTPVerification(),
            '/selectType': (context) => SelectTypeScreen(),
            '/pending': (context) => PendingJobs()
            // '/ePodView': (context) => EpodView()
          },
          builder: EasyLoading.init(),
          supportedLocales: [
            Locale('en', 'US'),
            Locale('ar', ''),
          ],
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
        ));
  }
}
