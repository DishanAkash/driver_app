import 'package:e_driver/screens/signin_with_password.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/localization_service.dart';
import '../shared_widgets/rectangular_button.dart';

class TypeLink extends StatefulWidget {
  const TypeLink({Key? key}) : super(key: key);

  @override
  State<TypeLink> createState() => _TypeLinkState();
}

class _TypeLinkState extends State<TypeLink> {
  TextEditingController typeIpController = TextEditingController();
  //CheckInternet? _checkInternet;

  @override
  void initState() {
    // _checkInternet = Provider.of<CheckInternet>(context, listen: false);
    // _checkInternet?.checkRealtimeConnection();
    super.initState();

    //serverIpController.text = 'mapp.smartlogix.lk'
    // uat-ntms.smartlogix.lk;
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Type your URL'),
      ),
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
          SingleChildScrollView(
            child: Container(
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 30,
                  ),
                  Image(
                    image: const AssetImage('assets/login.png'),
                    height: height / 2.5,
                    width: width,
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                    width: width,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(
                          height: 30,
                        ),
                        TextFormField(
                          // enabled: false,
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
                                  image: AssetImage('assets/ip.png'),
                                  height: 30,
                                  width: 40,
                                ),
                              ),
                            ),
                            hintText: 'Type your Link',

                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(0))),
                          ),
                          controller: typeIpController,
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
                        RectangularButton(
                          text: 'Save',
                          buttonSize: Size(width - 40, 50),
                          fontSize: 16,
                          action: () async {
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setString('baseUrl', typeIpController.text);

                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (BuildContext context) =>
                                    SignInWithPassword(),
                              ),
                              (route) =>
                                  false, //if you want to disable back feature set to false
                            );
                          },
                          backgroundColor: Color(0xFF77BED2),
                          foregroundColor: Colors.white,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ));
  }
  }

