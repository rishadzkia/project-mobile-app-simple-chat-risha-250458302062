import 'package:flutter/widgets.dart';
import 'package:get/state_manager.dart';
import 'package:get_x_firebase/controller/auth_controller.dart';
import 'package:get_x_firebase/pages/email_verif.dart';
import 'package:get_x_firebase/pages/home_page.dart';
import 'package:get_x_firebase/pages/login_page.dart';

// Get view itu sama kayak StatelessWidget, tp dia udh include controller nya,
//jadi kita gak perlu nulis Get.find<AuthController>() lagi buat manggil controller nya, cukup pake controller aja
class RootPage extends GetView<AuthController> {
  const RootPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // Dipecah jadi 3 kondisi
      // 1. Kalau belum login
      // 2. Kalau udh login tapi email nya belum verified
      // 3. kalau udah login dan email udah verified

      final currentUser = controller.user.value;

      // 1. Kalau belum login
      if (currentUser == null) return LoginPage();

      // 2. Kalau udh login tapi email nya belum verified
      if (!currentUser.emailVerified) {
        return EmailVerifPage();
      }

      // 3. kalau udah login dan email udah verified
      return HomePage();
    });
  }
}
