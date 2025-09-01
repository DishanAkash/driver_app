import 'package:flutter_easyloading/flutter_easyloading.dart';

class LoadingService {
  showToast(
      {String msg = "", toastPosition = EasyLoadingToastPosition.bottom}) {
    EasyLoading.showToast(msg, toastPosition: toastPosition);
  }

  showLoading({String txt = "Please wait..."}) {
    EasyLoading.show(status: txt, maskType: EasyLoadingMaskType.black);
  }

  stopLoading() {
    EasyLoading.dismiss();
  }
}
