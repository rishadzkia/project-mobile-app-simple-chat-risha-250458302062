import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_firebase/controller/auth_controller.dart';
// Pake stf krn bakal ada form nya

class RegisPage extends StatefulWidget {
  const RegisPage({super.key});

  @override
  State<RegisPage> createState() => _RegisPageState();
}

class _RegisPageState extends State<RegisPage> {
  // Ini buat nampung inputan email dan password, nani bisa dipake buat login
  final emailC = TextEditingController();
  final passC = TextEditingController();

  final authC = Get.find<AuthController>();
  // Kalau true, password nya disembunyikan, kalau false, password nya ditampilkan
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
      appBar: AppBar(title: Text("Register"), centerTitle: true),
      // Safe Area = Container
      body: SafeArea(
        child: Center(
          // Biar bisa di scroll saat keyboard muncul
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            // Kalo buka nya di tab atau landscape, form nya ngga melebar sesuai layar device
            // Jadi kita ngasih ukuran maksimal nya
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
                        "Silahkan Registrasi untuk melanjutkan",
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 16),
                      TextField(
                        controller: emailC,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          label: Text("Email"),
                          border: OutlineInputBorder(),
                          hintText: "Masukkan Email",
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
                        onSubmitted: (context) async {
                          if (authC.loading.value) return;
                          final ok = await _submit();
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
                            authC.loading.value ? "Loading..." : "Register",
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      TextButton(
                        // Get back = Untuk balik ke satu halaman sebelumnya
                        onPressed: () => Get.back(),
                        child: Text("Sudah punya akun? Login!"),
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
    final password = passC.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Gagal', 'Email dan password tidak boleh kosong');
      return false;
    }

    final ok = await authC.register(email, password.trim());
    return ok;
  }
}
