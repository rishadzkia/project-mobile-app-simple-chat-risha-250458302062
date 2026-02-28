import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/auth_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Ini buat nampung inputan email dan password, nanti bisa dipake buat login
  final emailC = TextEditingController();
  final passC = TextEditingController();

  final authC = Get.find<AuthController>();

  // kalau true, password nya disembunyikan, kalau false, password nya ditampilkan
  bool _obsecurePassword = true;

  @override
  void dispose() {
    emailC.dispose();
    passC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Page"), centerTitle: true),
      body: SafeArea(
        child: Center(
          // Biar bisa di scroll kalau keyboard muncul
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            // Kalau bukanya di tab atau landscape form nya ga melebar sesuai layar
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 420),
              child: Card(
                elevation: 0,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(
                        Icons.account_circle_sharp,
                        size: 50,
                        color: Colors.blue,
                      ),
                      SizedBox(height: 16),
                      Text("Selamat Datang", textAlign: TextAlign.center),
                      SizedBox(height: 16),
                      Text(
                        "Silahkan login untuk melanjutkan",
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 16),
                      TextField(
                        controller: emailC,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          label: Text("Email"),
                          border: OutlineInputBorder(),
                          hintText: "Masukkan email",
                          prefixIcon: Icon(Icons.email),
                        ),
                      ),
                      SizedBox(height: 16),
                      TextField(
                        controller: passC,
                        obscureText: _obsecurePassword,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          labelText: "Password",
                          prefixIcon: Icon(Icons.lock_outline),
                          border: OutlineInputBorder(),
                          suffixIcon: IconButton(
                            onPressed: () => setState(
                              () => _obsecurePassword = !_obsecurePassword,
                            ),
                            icon: Icon(
                              _obsecurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                        ),
                        onSubmitted: (value) async {
                          if (authC.loading.value) return;

                          final ok = await _submit();
                          // Mounted itu buat ngecek, kita masih berada di halaman tersebut (halaman pas ngisi passowrd dan email)
                          // Kalau submit sudah berhasil dan kita masih berada di halaman tersebut, baru kita pindah ke halaman root (halaman utama setelah login)
                          //
                          if (ok && mounted) {
                            Get.offAllNamed('/');
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      Obx(
                        () => ElevatedButton(
                          onPressed: authC.loading.value
                              ? null
                              : () async {
                                  final ok = await _submit();
                                  if (ok && mounted) {
                                    Get.offAllNamed('/');
                                  }
                                },
                          child: Text(
                            authC.loading.value ? "Loading..." : "Login",
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      TextButton(
                        onPressed: () => Get.toNamed('/reset'),
                        child: Text("Lupa Password?"),
                      ),
                      TextButton(
                        onPressed: () => Get.toNamed('/register'),
                        child: Text("Belum punya akun? Register!"),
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
    final password = passC.text;

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Gagal', 'Emal dan password tidak boleh kosong');
      return false;
    }

    final ok = await authC.login(email, password.trim());
    return ok;
  }
}
