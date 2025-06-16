import 'package:aryanherbals/app/modules/new_customer_module/new_customer_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../theme/app_colors.dart';
import '../../utils/strings.dart';
import '../../widgets/commonButton.dart';
import '../../widgets/commonTextField.dart';
import '../../widgets/customAppBar.dart';

class NewCustomerPage extends GetView<NewCustomerController> {
  const NewCustomerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(
        title: createNewCustomer,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
          ),
          child: Column(
            children: [
              const SizedBox(
                height: 10,
              ),
              CommonTextFieldWidget(
                obscureText: false,
                hint: name,
                controller: controller.nameController,
                onChanged: (value) {},
                validator: (String) {},
              ),
              CommonTextFieldWidget(
                obscureText: false,
                hint: mobileNumber,
                controller: controller.mobileController,
                onChanged: (value) {},
                keyboardType: TextInputType.number,
                maxLength: 10,
                validator: (String) {},
              ),
              CommonTextFieldWidget(
                obscureText: false,
                hint: email,
                controller: controller.emailController,
                onChanged: (value) {
                  controller.isEmailValid.value = controller.isValidEmail(value);
                },
                validator: (String) {},
              ),
              CommonTextFieldWidget(
                obscureText: false,
                hint: gstIn,
                controller: controller.gstinController,
                maxLength: 11,
                onChanged: (value) {},
                validator: (String) {},
              ),/*
              InkWell(
                onTap: () => controller.addAttachmentsDialog(context: context, isPanCard: true),
                child: CommonTextFieldWidget(
                  obscureText: false,
                  hint: panCard,
                  controller: controller.panController,
                  onChanged: (value) {
                    print(value);
                  },
                  validator: (String) {},
                  suffixWidget: Image.asset(
                    'assets/images/solar_upload-linear.png',
                    height: 24,
                    width: 24,
                  ),
                ),
              ),*/
/*              InkWell(
                onTap: () => controller.addAttachmentsDialog(context: context, isPanCard: false),
                child: CommonTextFieldWidget(
                  obscureText: false,
                  hint: aadharCard,
                  controller: controller.aadharController,
                  onChanged: (value) {},
                  validator: (String) {},
                  suffixWidget: Image.asset(
                    'assets/images/solar_upload-linear.png',
                    height: 24,
                    width: 24,
                  ),
                ),
              ),*/
              CommonTextFieldWidget(
                obscureText: false,
                hint: address,
                controller: controller.addressController,
                maxLine: 3,
                onChanged: (value) {},
                validator: (String) {},
                height: 120,
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Obx(
        () => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: controller.showLoader.value
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: CupertinoActivityIndicator(
                      color: greenColor,
                      radius: 20,
                    ),
                  ),
                )
              : CommonButton(
                  textColor: whiteColor,
                  buttonColor: greenColor,
                  buttonName: send,
                  onClick: () {
                    controller.verifyAndRegister();
                  },
                ),
        ),
      ),
    );
  }
}
