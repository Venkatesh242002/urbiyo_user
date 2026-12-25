import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:vlr/controllers/auth_controller.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/base/custom_button.dart';
import 'package:vlr/views/base/custom_image.dart';
import 'package:vlr/views/screens/auth_screens/component/or_containue_widget.dart';
import 'package:vlr/views/widget/text_box/app_text_box.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context).size;

    return Scaffold(
      body: GetBuilder<AuthController>(builder: (authController) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sizedBoxHeight(height: mediaQuery.height * 0.05),
            CustomImage(
              path: Assets.imagesLoginBackground,
              width: double.infinity,
              fit: BoxFit.contain,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHeight(height: 4),
                    CustomText(
                      "Welcome Back",
                      style: Helper(context).textTheme.displaySmall,
                    ),
                    sizedBoxHeight(height: 4),
                    CustomText(
                      "Login to your Urbiyo account",
                      style: Helper(context).textTheme.bodyMedium,
                    ),
                    sizedBoxHeight(height: 16),
                    AppTextFieldWithHeading(
                        controller: authController.emailController,
                        labelText: "Email",
                        preFixWidget: Icon(
                          Icons.email_outlined,
                          color: context.greyTheme,
                        ),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your email address';
                          }

                          final email = value.trim();

                          final emailRegex = RegExp(
                            r'^[a-zA-Z0-9.!#$%&*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?)+$',
                          );

                          if (!emailRegex.hasMatch(email)) {
                            return 'Please enter a valid email address';
                          }

                          return null;
                        }),
                    sizedBoxHeight(height: 16),
                    AppTextFieldWithHeading(
                        controller: authController.passwordController,
                        labelText: "Password",
                        preFixWidget: Icon(
                          Icons.lock_outline,
                          color: context.greyTheme,
                        ),
                        keyboardType: TextInputType.emailAddress,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your email address';
                          }

                          final email = value.trim();

                          final emailRegex = RegExp(
                            r'^[a-zA-Z0-9.!#$%&*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?)+$',
                          );

                          if (!emailRegex.hasMatch(email)) {
                            return 'Please enter a valid email address';
                          }

                          return null;
                        }),
                    sizedBoxHeight(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomText(
                          "Forgot Password?",
                          style: Helper(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: context.textPrimary),
                        ),
                      ],
                    ),
                    sizedBoxHeight(height: 16),
                    CustomButton(
                      onTap: () {},
                      title: "Login",
                    ),
                    sizedBoxHeight(height: 16),
                    OrContinueWidget(),
                    sizedBoxHeight(height: 16),
                    CustomButton(
                      onTap: () {},
                      type: ButtonType.secondary,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            Assets.svgsGoogleLogo,
                            height: 20,
                            width: 20,
                            fit: BoxFit.cover,
                          ),
                          sizedBoxWidth(width: 8),
                          CustomText(
                            "Continue with Google",
                            style: Helper(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHeight(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          "Don't have an account?",
                          style: Helper(context).textTheme.bodyMedium,
                        ),
                        CustomButton(
                          type: ButtonType.tertiary,
                          onTap: () {},
                          title: "Register",
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            CustomImage(
              path: Assets.imagesLoginScreenBottom,
              width: double.infinity,
              fit: BoxFit.cover,
            )
          ],
        );
      }),
    );
  }
}
