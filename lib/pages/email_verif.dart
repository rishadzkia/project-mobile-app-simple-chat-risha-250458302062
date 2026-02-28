import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_x_firebase/controller/auth_controller.dart';

// Ini page buat verifikasi email, nanti kalau user udah login tapi emailnya belum terverifikasi,
//dia bakal disuruh buat verifiksi email dulu sebelum bisa masuk ke halaman utama
class EmailVerifPage extends GetView<AuthController> {
  const EmailVerifPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final currentUser = controller.user.value;

      if (currentUser == null) {
        Future.microtask(() => Get.offAllNamed('/'));
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      if (currentUser.emailVerified) {
        Future.microtask(() => Get.offAllNamed('/'));
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      final email = currentUser.email ?? 'No Email';

      return Scaffold(
        appBar: AppBar(
          title: Text("Verifikasi Email"),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () async {
                await controller.logout();
                Get.offAllNamed('/');
              },
              icon: Icon(Icons.logout),
            ),
          ],
        ),
        body: SafeArea(
          child: Center(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 520),
                  child: Card(
                    elevation: 2,
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Icon(
                            Icons.mark_email_unread_outlined,
                            size: 50,
                            color: Colors.orange,
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Silakan cek email untuk verifikasi",
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Kami sudah mengirimkan email verifikasi ke ${email}, silakan cek email kamu dan klik link verifikasinya, cek bagian spam juga!",
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: () async {
                              await controller.sendEmailVerification();
                            },
                            icon: Icon(Icons.send),
                            label: Text("Kirim ulang email"),
                          ),
                          SizedBox(height: 8),
                          OutlinedButton.icon(
                            onPressed: () async {
                              await controller.reloadUser();
                              if (controller.isEmailVerified) {
                                Get.offAllNamed('/');
                              } else {
                                Get.snackbar(
                                  'Belum verifikasi',
                                  "Email belum terverifikasi, silakan cek email kamu",
                                );
                              }
                            },
                            label: Text("Sudah klik link verifikasi?"),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
