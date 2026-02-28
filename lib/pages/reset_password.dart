import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_x_firebase/controller/auth_controller.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final emailC = TextEditingController();

  final authC = Get.find<AuthController>();

  @override
  dispose() {
    emailC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Reset Password"), centerTitle: true),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 420),
              child: Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(
                        Icons.lock_reset_outlined,
                        size: 50,
                        color: Colors.blue,
                      ),
                      SizedBox(height: 16),
                      Text(
                        "Lupa password?",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        "Masukkan email untuk melakukan reset password",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 16),
                      TextField(
                        controller: emailC,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: "Email",
                          hintText: "Masukkan email",
                          prefixIcon: Icon(Icons.email),
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (value) async {
                          if (authC.loading.value) return;
                          final ok = await _submit();
                          if (ok && mounted) {
                            Get.back();
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      Obx(
                        () => FilledButton.icon(
                          onPressed: authC.loading.value
                              ? null
                              : () async {
                                  final ok = await _submit();
                                  if (ok && mounted) {
                                    Get.back();
                                  }
                                },
                          icon: Icon(Icons.send),
                          label: Text(
                            authC.loading.value
                                ? "Loading..."
                                : "Kirim link reset password",
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      TextButton(
                        onPressed: () => Get.back(),
                        child: Text("Kembali ke login"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<bool> _submit() async {
    final email = emailC.text.trim();

    if (email.isEmpty) {
      Get.snackbar('Gagal', 'Email tidak boleh kosong');
      return false;
    }

    final ok = await authC.sendResetPassword(email);
    return ok;
  }
}
