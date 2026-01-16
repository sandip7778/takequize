import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../Screen/HomeScreen.dart';
import '../Screen/login_screen.dart';


class AuthController extends GetxController {
  final _storage = const FlutterSecureStorage();

  var isLoggedIn = false.obs;
  var name = ''.obs;
  var email = ''.obs;
  var password = ''.obs;  // renamed from userId to password

  // ---------------- REGISTER ----------------
  Future<void> register({
    required String name,
    required String email,
    required String password,  // renamed here
  }) async {
    await _storage.write(key: 'name', value: name);
    await _storage.write(key: 'email', value: email);
    await _storage.write(key: 'password', value: password);  // changed key from userId
    await _storage.write(key: 'isLoggedIn', value: 'true');
    this.name.value = name;
    this.email.value = email;
    this.password.value = password;
    isLoggedIn.value = true;

    Get.offAll(() => const HomeScreen());
  }

  // ---------------- LOGIN ----------------
  Future<void> login({
    required String email,
    required String password,  // renamed here
  }) async {
    String? storedEmail = await _storage.read(key: 'email');
    String? storedPassword = await _storage.read(key: 'password');  // read password instead of userId

    if (storedEmail == email && storedPassword == password) {
      name.value = await _storage.read(key: 'name') ?? '';
      this.email.value = storedEmail!;
      this.password.value = storedPassword!;
      isLoggedIn.value = true;
      await _storage.write(key: 'isLoggedIn', value: 'true');
      Get.offAll(() => const HomeScreen());
    } else {
      Get.snackbar('Login Failed', 'Invalid email or password',
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  // ---------------- LOGOUT ----------------
  Future<void> logout() async {

    await _storage.delete(key: 'isLoggedIn');
    isLoggedIn.value = false;

    Get.offAll(() =>  LoginScreen());
  }

  // ---------------- SPLASH CHECK ----------------
  Future<void> checkLogin() async {
    String? isLoggedInFlag = await _storage.read(key: 'isLoggedIn');

    if (isLoggedInFlag == 'true') {
      name.value = await _storage.read(key: 'name') ?? '';
      email.value = await _storage.read(key: 'email') ?? '';
      password.value = await _storage.read(key: 'password') ?? '';
      isLoggedIn.value = true;

      Get.offAll(() => const HomeScreen());
    } else {
      Get.offAll(() => LoginScreen());
    }
  }

}
