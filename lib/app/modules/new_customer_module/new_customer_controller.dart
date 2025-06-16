import 'dart:io';

import 'package:aryanherbals/app/theme/app_colors.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../networking/api_client.dart';
import '../../routes/app_pages.dart';
import '../../utils/user_preferences.dart';
import '../../widgets/sessionExpiryDialog.dart';

class NewCustomerController extends GetxController {
  var showLoader = false.obs;
  var isEmailValid = false.obs;
  Rx<File>? panCard;
  Rx<File>? adharCard;
  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController gstinController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController panController = TextEditingController();
  TextEditingController aadharController = TextEditingController();

  Future<void> createNewCustomer() async {
    showLoader.value = true;
    var apiClient = ApiClient();
    await apiClient
        .createCustomer(await UserPref().getToken(), nameController.text, mobileController.text, emailController.text, gstinController.text,
            /*panCard!.value, adharCard!.value,*/ addressController.text)
        .then((value) {
      if (value.status == true) {
        print('Customer created : ${value.message}');
        showSnackbar('Submitted', value.message ?? '');
        showLoader.value = false;
        Get.offNamed(Routes.NEW_ORDER);
      } else {
        showLoader.value = false;
        showSnackbar('OOPS', value.message ?? '');
        print('INSIDE ELSE create Customer : ${value.message}');
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      if (error is DioException) {
        if (error.response?.statusCode == 401) {
          // Show session expired dialog on 401 error
          SessionExpiredDialog.show(Get.context!); // Assuming you're using GetX for context
        } else {
          showSnackbar('OOPS', error.toString() ?? '');
        }
      } else {
        showSnackbar('OOPS', error.toString() ?? '');
      }      print("INSIDE ERROR create Customer : ${error.toString()}");
    });
  }

  bool isValidEmail(String email) {
    final RegExp emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,15}$');
    return emailRegex.hasMatch(email);
  }

  void addAttachmentsDialog({required BuildContext context, required bool isPanCard}) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  if (isPanCard) {
                    pickImage(ImageSource.gallery, true);
                    Navigator.of(context).pop();
                  } else {
                    pickImage(ImageSource.gallery, false);
                    Navigator.of(context).pop();
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  if (isPanCard) {
                    pickImage(ImageSource.camera, true);
                    Navigator.of(context).pop();
                  } else {
                    pickImage(ImageSource.camera, false);
                    Navigator.of(context).pop();
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void pickImage(ImageSource source, bool isPanCard) async {
    final pickedFile = await ImagePicker().pickImage(source: source);

    if (pickedFile != null) {
      print("picked file : ${pickedFile}");
      try {
        final imageFile = File(pickedFile.path);

        if (imageFile.existsSync()) {
          print("imageFile.path ${imageFile.path}");
          if (isPanCard) {
            panCard = imageFile.obs;
            print("panCard!.value file : ${panCard}");
          } else {
            adharCard = imageFile.obs;
            print("adharCard!.value file : ${adharCard?.value}");
          }
          update();
        } else {
          print('Image file does not exist');
        }
      } catch (e) {
        print('Error while handling the image: $e');
      }
    } else {
      print('No image picked');
    }

    update();
  }

  void showSnackbar(String title, String message, {Icon? icon}) {
    Get.snackbar(
      title,
      message,
      icon: const Icon(Icons.person, color: Colors.white),
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.black87,
      borderRadius: 20,
      margin: const EdgeInsets.all(15),
      colorText: whiteColor,
      duration: const Duration(seconds: 3),
      isDismissible: true,
      // dismissDirection: SnackDismissDirection.HORIZONTAL,
      forwardAnimationCurve: Curves.easeOutBack,
    );
  }

  /// Verify and Register
  void verifyAndRegister() {
    if (nameController.text.isEmpty) {
      showSnackbar('Name Required', 'Field cant be empty');
    } else if (mobileController.text.isEmpty) {
      showSnackbar('Number Required', 'Field cant be empty');
    } else if (mobileController.text.length < 10) {
      showSnackbar('Check Number', 'Invalid Mobile Number');
    } else if (isEmailValid.value == false) {
      showSnackbar('Email not valid', 'Please check email');
    } else if (emailController.text.isEmpty) {
      showSnackbar('Email Required', 'Field cant be empty');
    } else if (gstinController.text.isEmpty) {
      showSnackbar('Enter Gstin', 'please enter your Gstin');
    }/* else if (panCard?.value.path == '' || panCard?.value == null) {
      showSnackbar('Pan card photo Required', 'upload your Pan card picture');
    } else if (adharCard?.value.path == '' || adharCard?.value == null) {
      showSnackbar('Aadhar Photo required', 'Aadhar card photo required');
    } */else if (addressController.text.isEmpty) {
      showSnackbar('Address Required', 'Address cant be empty');
    } else {
      createNewCustomer();
    }
  }
}
