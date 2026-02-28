import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_firebase/firebase_options.dart';
import 'package:get_x_firebase/pages/email_verif.dart';
import 'package:get_x_firebase/pages/home_page.dart';
import 'package:get_x_firebase/pages/login_page.dart';
import 'package:get_x_firebase/pages/regis_page.dart';
import 'package:get_x_firebase/pages/reset_password.dart'; 
import 'package:get_x_firebase/pages/root_page.dart';

import 'binding/auth_binding.dart';

void main() async {
  // Daftarin bindings
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      // Taruh disini biar bindingnya berlaku di semua page
      initialBinding: AuthBinding(),

      // initial route
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const RootPage()),
        GetPage(name: '/login', page: () => const LoginPage()),
        GetPage(name: '/reset', page: () => const ResetPasswordPage()),
        GetPage(name: '/register', page: () => const RegisPage()),
        GetPage(name: '/verify', page: () => const EmailVerifPage()),
        GetPage(name: '/home', page: () => HomePage()),
      ],
      // Removed 'home' property to avoid conflict with initialRoute
    );
  }
}
