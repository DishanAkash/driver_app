import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/shared_widgets/rectangular_button.dart';
import 'package:flutter/material.dart';

class JobRejectAlert extends StatelessWidget {
  final String descriptionMsg;

  const JobRejectAlert({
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
              height: 15,
            ),
            Image(
              image: AssetImage('assets/thumb-down.png'),
              height: 140,
              width: 140,
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              AppLocalizations.of(context)!.translate('reason_for_reject'),
              style: const TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 20,
            ),
            ReasonSelectView(
              reason: AppLocalizations.of(context)!.translate('sick'),
            ),
            ReasonSelectView(
              reason: AppLocalizations.of(context)!.translate('leave'),
            ),
            ReasonSelectView(
              reason: AppLocalizations.of(context)!.translate('break_down'),
            ),
            ReasonSelectView(
              reason: AppLocalizations.of(context)!.translate('maintain_works'),
            ),
            ReasonSelectView(
              reason: AppLocalizations.of(context)!.translate('other'),
            ),
            const Spacer(),
            RectangularButton(
              text: AppLocalizations.of(context)!.translate('submit'),
              buttonSize: Size(220, 46),
              fontSize: 16,
              action: () async {},
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            const SizedBox(
              height: 5,
            ),
          ],
        ),
      ),
    );
  }
}

class ReasonSelectView extends StatefulWidget {
  final String reason;
  const ReasonSelectView({required this.reason});

  @override
  State<ReasonSelectView> createState() => _ReasonSelectView(reason: reason);
}

class _ReasonSelectView extends State<ReasonSelectView> {
  bool isChecked = false;
  final String reason;

  _ReasonSelectView({required this.reason});

  @override
  Widget build(BuildContext context) {
    Color getColor(Set<MaterialState> states) {
      const Set<MaterialState> interactiveStates = <MaterialState>{
        MaterialState.pressed,
        MaterialState.hovered,
        MaterialState.focused,
      };
      if (states.any(interactiveStates.contains)) {
        return Colors.blue;
      }
      return Colors.green;
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                reason,
                style: const TextStyle(
                  color: Colors.black,
                ),
              ),
              SizedBox(
                height: 8,
                width: 8,
                child: Checkbox(
                  checkColor: Colors.white,
                  fillColor: MaterialStateProperty.resolveWith(getColor),
                  value: isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),
              ),
            ],
          ),
          Divider(),
        ],
      ),
    );
  }
}
