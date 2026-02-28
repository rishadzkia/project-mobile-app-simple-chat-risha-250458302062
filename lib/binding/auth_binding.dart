// Ini binding dipisah biar rapi, jadi gak perlu nulis binding di semua page

import 'package:get/get.dart';

import '../controller/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    // permanent: true => Biar controllernya gak kehapus walaupun kita keluar dari page, jadi cuma 
    Get.put(AuthController(), permanent: true);
  }

}