// Semua logic controller buat auth ditaro disini

// Kayak function buat login, function buat registrasi, logout, reset password, dll.

// Controller isinya function

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  // Karena kita pakai firebase, jadi kita perlu panggil firebase auth nya biar bisa dipakai
  // buat login, regis, dll.

  // Panggil firebase auth
  // _auth = custom nama variabel
  // Ini private, gabisa diakses di luar auth controller = tandanya _
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Dipaai buat handle loading, jadi kalau proses loading, bakal muncul loading
  // Kalau selesai loading, loading nya hilang
  // false = Loading mati diawal
  final RxBool loading = false.obs;

  // Rxn<User> = Buat nampung data user yang login, kalau gak ada user yg login, nilainya null
  // user = wada menampung data user yg login
  final Rxn<User> user = Rxn<User>();

  @override
  void onInit() {
    super.onInit();
    // user.bindStream = Buat ngasih tau ke user, kalau ada peruahan data user, misalnya login,
    // logout, regis, dll.
    // userChanges() => Login/Logout + Perubahan info user
    user.bindStream(_auth.userChanges());
  }

  // Ini function buat loin, nnt dipanggil di login page,
  bool get isLoggedIn => user.value != null;

  bool get isEmailVerified => user.value?.emailVerified ?? false;

  // Fungsi Regis
  Future<bool> register(String email, String password) async {
    loading.value = true;
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update local user state immediately so UI reacts without waiting
      user.value = _auth.currentUser;

      await sendEmailVerification();

      Get.snackbar(
        'Sukses',
        'Akun selesai dibuat, silakan cek email untuk verifikasi',
      );
      return true;
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Gagal', '${e.message}');
      return false;
    } finally {
      loading.value = false;
    }
  }

  // Fungsi untuk login
  Future<bool> login(String email, String password) async {
    loading.value = true;
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);

      // Ensure the bound `user` is updated immediately after sign-in
      user.value = _auth.currentUser;

      final currentUser = _auth.currentUser;
      if (currentUser != null && !currentUser.emailVerified) {
        Get.snackbar(
          'Perlu Verifikasi',
          "Silakan cek email untuk verifikasi akun",
        );
      } else {
        Get.snackbar('Sukses', 'Login berhasil');
      }
      return true;
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Gagal', '${e.message}');
      return false;
    } finally {
      loading.value = false;
    }
  }

  // Fungsi untuk email verification
  Future<void> sendEmailVerification() async {
    final currentUser = _auth.currentUser;
    if (currentUser == null) {
      Get.snackbar('Gagal', "Tidak ada user yang login");
      return;
    }
    if (currentUser.emailVerified) {
      Get.snackbar('Info', "Email sudah terverifikasi");
      return;
    }

    await currentUser.sendEmailVerification();
    Get.snackbar('Sukses', "Email verifikasi sudah dikirim, silakan cek email");
  }

  // Fungsi untuk reload user, biar bisa cek email verification setelah user klik link verifikasi di email
  Future<void> reloadUser() async {
    final currentUser = _auth.currentUser;
    if (currentUser == null) return;

    await currentUser.reload();

    user.value = _auth.currentUser;
  }

  // Fungsi untuk logout
  Future<void> logout() async {
    await _auth.signOut();
    // Clear local user state so UI updates immediately
    user.value = null;
    Get.snackbar('Sukses', "Logout berhasil");
  }

  // Fungsi untuk reset password
  Future<bool> sendResetPassword(String email) async {
    loading.value = true;

    try {
      await _auth.sendPasswordResetEmail(email: email);
      Get.snackbar(
        'Terkirim',
        'Email reset password sudah dikirim, silakan cek email',
      );
      return true;
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Gagal', '${e.message}');
      return false;
    } finally {
      loading.value = false;
    }
  }
}
