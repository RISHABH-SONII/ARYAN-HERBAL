import 'package:aryanherbals/app/networking/api_client.dart';
import 'package:aryanherbals/app/utils/myService.dart';
import 'package:aryanherbals/app/utils/user_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../routes/app_pages.dart';
import '../../widgets/mySnackbar.dart';

class LoginController extends GetxController {
  TextEditingController userIdController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  var showLoader = false.obs;
  var enableButton = false.obs;
  var isEmailValid = false.obs;
  var showPassword = true.obs;

  final myService = Get.find<MyService>();
  @override
  Future<void> onInit() async {
    super.onInit();
    await getRememberButtonValue();
    if (enableButton.value) {
      getUserCredentials();
    }
  }

  Future<void> verifyAndLogin() async {
    if (userIdController.text.isEmpty) {
      showSnackbar('Email Required', 'Field cant be empty');
    } else if (passwordController.text.isEmpty) {
      showSnackbar('Password Required', 'Field cant be empty');
    } else if (passwordController.text.length < 8) {
      showSnackbar('Password invalid', 'Minimum length 8 characters');
    }
    // else if (isEmailValid.value == false) {
    //   showSnackbar('Invalid email', 'Please check email');
    // }
    else {
      login(userIdController.text, passwordController.text, enableButton.value);
    }
  }

  Future<void> login(userId, password, rememberMe) async {
    showLoader.value = true;
    await UserPref().setRememberMe(rememberMe);
    var apiClient = ApiClient();

    await apiClient.userLogin(userId, password, rememberMe).then((value) async {
      if (value.status == true) {
        print('Login Successful : ${value.message}');
        if (rememberMe) {
          saveUserCredentials();
        }
        myService.isSalesManLoggedIn.value = value.role ?? 'salesperson';
        await saveUserDetails(value.data?.userId, value.data?.token, value.role);
        myService.userName.value = value.data?.username ?? 'Not Available';
        myService.userEmail.value = value.data?.email ?? 'Not Available';
        myService.userProfileImage.value = value.data?.image ?? 'Not Available';
        showLoader.value = false;
        Get.offAllNamed(Routes.DASHBOARD);
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE : ${value.message}');
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      showSnackbar('OOPS', error.toString() ?? '');
      print("INSIDE ERROR : ${error.toString()}");
    });
  }

  void changeShowPasswordStatus() {
    showPassword.value = !showPassword.value;
  }

  Future<void> saveUserCredentials() async {
    await UserPref().setUserEmail(userIdController.text);
    await UserPref().setUserPass(passwordController.text);
  }

  Future<void> getUserCredentials() async {
    userIdController.text = await UserPref().getUserEmail();
    passwordController.text = await UserPref().getUserPass();
    isEmailValid.value = isValidEmail(userIdController.text);
  }

  Future<void> getRememberButtonValue() async {
    enableButton.value = await UserPref().getRememberMe();
  }

  Future<void> saveUserDetails(userID, token, role) async {
    await UserPref().setUserID(userID);
    await UserPref().setToken(token);
    await UserPref().setUserRole(role);
  }

  bool isValidEmail(String email) {
    final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,15}$');
    return emailRegex.hasMatch(email);
  }
}
