import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/shared_widgets/rectangular_button.dart';
import 'package:flutter/material.dart';

class JobAcceptAlert extends StatelessWidget {
  final String descriptionMsg;

  const JobAcceptAlert(
      {
      required this.descriptionMsg,
      });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      // backgroundColor: Colors.grey,
      content: Container(
        width: 450,
        height: 490,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
           
            const SizedBox(
              height: 25,
            ),
            const Image(
              image: AssetImage('assets/thumb-up.png'),
              height: 160,
              width: 180,
            ),
            const SizedBox(
              height: 35,
            ),
            Text(
              AppLocalizations.of(context)!
                            .translate('new_job_accepted'),
              style: const TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 25,
            ),
            Text(
              descriptionMsg,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            
            const Spacer(),
            RectangularButton(
              text: AppLocalizations.of(context)!
                            .translate('done'),
              buttonSize: Size(220, 46),
              fontSize: 16,
              action: () async {
               
              },
              backgroundColor: Colors.green.shade800,
              foregroundColor: Colors.white,
            ),
             const SizedBox(
              height: 15,
            ),
          ],
        ),
      ),
    );
  }
}
