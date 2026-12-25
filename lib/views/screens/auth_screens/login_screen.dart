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
import 'package:vlr/views/screens/auth_screens/register_screen.dart';
import 'package:vlr/views/screens/dashboard/dashboard_screen.dart';
import 'package:vlr/views/widget/text_box/app_text_box.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email address';
    }

    final emailRegex = RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$',
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your password';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final keyboardVisible = MediaQuery.viewInsetsOf(context).bottom > 0;

            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: GetBuilder<AuthController>(
                    builder: (authController) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: keyboardVisible
                                ? 8
                                : constraints.maxHeight * 0.025,
                          ),

                          // Top decorative image.
                          if (!keyboardVisible)
                            CustomImage(
                              path: Assets.imagesLoginBackground,
                              width: double.infinity,
                              fit: BoxFit.contain,
                            ),

                          // Login form.
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                            ),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 4),

                                  CustomText(
                                    "Welcome Back",
                                    style:
                                        Helper(context).textTheme.displaySmall,
                                  ),

                                  const SizedBox(height: 4),

                                  CustomText(
                                    "Login to your Urbiyo account",
                                    style: Helper(context).textTheme.bodyMedium,
                                  ),

                                  const SizedBox(height: 20),

                                  // Email field.
                                  AppTextFieldWithHeading(
                                    controller: authController.emailController,
                                    labelText: "Email",
                                    hindText: "Enter your email address",
                                    preFixWidget: Icon(
                                      Icons.email_outlined,
                                      color: context.greyTheme,
                                    ),
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    validator: _validateEmail,
                                  ),

                                  const SizedBox(height: 16),

                                  // Password field.
                                  AppTextFieldWithHeading(
                                    controller:
                                        authController.passwordController,
                                    labelText: "Password",
                                    hindText: "Enter your password",
                                    preFixWidget: Icon(
                                      Icons.lock_outline,
                                      color: context.greyTheme,
                                    ),
                                    keyboardType: TextInputType.visiblePassword,
                                    textInputAction: TextInputAction.done,
                                    obscureText: true,
                                    validator: _validatePassword,
                                    onFieldSubmitted: (_) {
                                      FocusScope.of(context).unfocus();
                                    },
                                  ),

                                  const SizedBox(height: 8),

                                  // Forgot password.
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      CustomText(
                                        "Forgot Password?",
                                        style: Helper(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: context.textPrimary,
                                            ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 20),

                                  // Login button.
                                  CustomButton(
                                    onTap: () {
                                      navigate(
                                          context: context,
                                          page: DashboardScreen());
                                      FocusScope.of(context).unfocus();

                                      if (_formKey.currentState!.validate()) {
                                        // Call your AuthController
                                        // login method here.
                                      }
                                    },
                                    title: "Login",
                                  ),

                                  const SizedBox(height: 16),

                                  OrContinueWidget(),

                                  const SizedBox(height: 16),

                                  // Google login.
                                  CustomButton(
                                    onTap: () {},
                                    type: ButtonType.secondary,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          Assets.svgsGoogleLogo,
                                          height: 20,
                                          width: 20,
                                          fit: BoxFit.contain,
                                        ),
                                        const SizedBox(width: 8),
                                        CustomText(
                                          "Continue with Google",
                                          style: Helper(context)
                                              .textTheme
                                              .bodyMedium,
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 16),

                                  // Register navigation.
                                  Center(
                                    child: Wrap(
                                      alignment: WrapAlignment.center,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        CustomText(
                                          "Don't have an account?",
                                          style: Helper(context)
                                              .textTheme
                                              .bodyMedium,
                                        ),
                                        CustomButton(
                                          type: ButtonType.tertiary,
                                          onTap: () {
                                            navigate(
                                                context: context,
                                                page: RegisterScreen());
                                          },
                                          title: "Register",
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 20),
                                ],
                              ),
                            ),
                          ),

                          const Spacer(),

                          // Bottom image hidden when keyboard opens.
                          if (!keyboardVisible)
                            CustomImage(
                              path: Assets.imagesLoginScreenBottom,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
