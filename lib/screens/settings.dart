import 'package:e_driver/screens/signin_with_password.dart';
import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/services/shared_preferances_service.dart';
import 'package:e_driver/settings/config.dart';
import 'package:e_driver/settings/constants.dart';
import 'package:e_driver/shared_widgets/rectangular_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Settings extends StatefulWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.translate('settings')),
        backgroundColor: mainAppColor,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: RectangularButton(
                    text: AppLocalizations.of(context)!.translate('logout'),
                    buttonSize: Size(MediaQuery.of(context).size.width - 40, 50),
                    fontSize: 16,
                    action: () async {
                      SharedPreferences prefs = await SharedPreferences.getInstance();
                      for (String key in prefs.getKeys()) {
                        if (key != 'baseUrl') {
                          prefs.remove(key);
                        }
                      }
                      Navigator.pushReplacementNamed(context, "/signinwithpassword");
                    },
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Center(
                  child: RectangularButton(
                    text: AppLocalizations.of(context)!.translate('select_user'),
                    buttonSize: Size(MediaQuery.of(context).size.width - 40, 50),
                    fontSize: 16,
                    action: () async {
                      Navigator.pushReplacementNamed(context, "/selectType");
                    },
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Text('Driver App: v 1.0',
              style: TextStyle(color: Colors.black38,
                fontSize: 20.0,
                fontWeight: FontWeight.bold),),
          )
        ],
      ),


    );
  }
}
