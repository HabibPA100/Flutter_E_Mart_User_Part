import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

import 'package:my_e_mart_user_part/consts/consts.dart';
import 'package:my_e_mart_user_part/controllers/auth_controller.dart';
import 'package:my_e_mart_user_part/views/home_screen/home.dart';
import 'package:my_e_mart_user_part/widgets_common/bg_widget.dart';

import '../../widgets_common/applogo_widget.dart';
import '../../widgets_common/custom_textField.dart';
import '../../widgets_common/our_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final AuthController controller = Get.put(AuthController());

  bool isCheck = false;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordRetypeController =
      TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    passwordRetypeController.dispose();
    super.dispose();
  }

  Future<void> signUpUser() async {
    // Empty Field Validation
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty ||
        passwordRetypeController.text.isEmpty) {
      VxToast.show(context, msg: "Please fill all fields");
      return;
    }

    // Password Match Validation
    if (passwordController.text != passwordRetypeController.text) {
      VxToast.show(context, msg: "Passwords do not match");
      return;
    }

    // Terms & Conditions
    if (!isCheck) {
      VxToast.show(
        context,
        msg: "Please accept Terms & Conditions",
      );
      return;
    }

    try {
      controller.isLoading.value = true;

      await controller.signupMethod(
        context: context,
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      await controller.storeUserData(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      VxToast.show(context, msg: loggedIn);

      Get.offAll(() => Home());
    } catch (e) {
      auth.signOut();

      VxToast.show(
        context,
        msg: e.toString(),
      );
    } finally {
      controller.isLoading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return bgWidget(
      bgWidget_child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Center(
          child: Column(
            children: [
              (context.screenHeight * 0.1).heightBox,

              applogoWidget(),

              10.heightBox,

              "Join the $appname"
                  .text
                  .white
                  .fontFamily(bold)
                  .size(18)
                  .make(),

              40.heightBox,

              Column(
                children: [
                  customTextField(
                    hint: NameHint,
                    title: Name,
                    isPass: false,
                    controller: nameController,
                  ),

                  customTextField(
                    hint: EmailHint,
                    title: Email,
                    isPass: false,
                    controller: emailController,
                  ),

                  customTextField(
                    hint: PassHint,
                    title: Pass,
                    isPass: true,
                    controller: passwordController,
                  ),

                  customTextField(
                    hint: PassHint,
                    title: RetypePass,
                    isPass: true,
                    controller: passwordRetypeController,
                  ),

                  Row(
                    children: [
                      Checkbox(
                        value: isCheck,
                        activeColor: redColor,
                        checkColor: whiteColor,
                        onChanged: (value) {
                          setState(() {
                            isCheck = value ?? false;
                          });
                        },
                      ),

                      10.widthBox,

                      Expanded(
                        child: RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: "I agree to the ",
                                style: TextStyle(
                                  color: fontGrey,
                                  fontFamily: regular,
                                ),
                              ),
                              TextSpan(
                                text: TermANDCond,
                                style: TextStyle(
                                  color: redColor,
                                  fontFamily: regular,
                                ),
                              ),
                              TextSpan(
                                text: " & ",
                                style: TextStyle(
                                  color: fontGrey,
                                  fontFamily: regular,
                                ),
                              ),
                              TextSpan(
                                text: PrivacyPolicy,
                                style: TextStyle(
                                  color: redColor,
                                  fontFamily: regular,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  20.heightBox,

                  Obx(() {
                    return controller.isLoading.value
                        ? const CircularProgressIndicator()
                        : ourButton(
                            our_color:
                                isCheck ? redColor : lightGrey,
                            our_title: SignUp,
                            our_textColor: whiteColor,
                            our_onPress: signUpUser,
                          );
                  }),

                  20.heightBox,

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AlreadyHaveAccount.text
                          .color(fontGrey)
                          .make(),

                      8.widthBox,

                      Login.text
                          .color(redColor)
                          .make()
                          .onTap(() {
                        Get.back();
                      }),
                    ],
                  ),
                ],
              )
                  .box
                  .white
                  .rounded
                  .padding(const EdgeInsets.all(16))
                  .width(context.screenWidth - 70)
                  .shadowSm
                  .make(),
            ],
          ),
        ),
      ),
    );
  }
}