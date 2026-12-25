import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:vlr/controllers/auth_controller.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/base/custom_button.dart';
import 'package:vlr/views/base/custom_image.dart';
import 'package:vlr/views/screens/auth_screens/component/or_containue_widget.dart';
import 'package:vlr/views/screens/auth_screens/login_screen.dart';
import 'package:vlr/views/widget/button/appbar_back_button.dart';
import 'package:vlr/views/widget/text_box/app_text_box.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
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

  String? _validateMobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your mobile number';
    }

    final mobile = value.trim();

    if (mobile.length != 10) {
      return 'Mobile number must be exactly 10 digits';
    }

    if (!RegExp(r'^[6-9]\d{9}$').hasMatch(mobile)) {
      return 'Please enter a valid mobile number';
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
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
        systemNavigationBarDividerColor: Colors.black,
        systemNavigationBarContrastEnforced: false,
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final keyboardVisible =
                  MediaQuery.viewInsetsOf(context).bottom > 0;

              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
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
                                      "Create Account",
                                      style: Helper(context)
                                          .textTheme
                                          .displaySmall,
                                    ),

                                    const SizedBox(height: 4),

                                    CustomText(
                                      "Join Urbiyo and explore salon, beauty products, appointments and more.",
                                      overflow: TextOverflow.clip,
                                      style:
                                          Helper(context).textTheme.bodyMedium,
                                    ),

                                    const SizedBox(height: 20),

                                    // Email field.
                                    Row(
                                      children: [
                                        Expanded(
                                          child: AppTextFieldWithHeading(
                                            controller: authController
                                                .firstNameController,
                                            labelText: "First Name",
                                            preFixWidget: Icon(
                                              Icons.person_outline,
                                              color: context.greyTheme,
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return "Enter you first name";
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        sizedBoxWidth(width: 8),
                                        Expanded(
                                          child: AppTextFieldWithHeading(
                                            controller: authController
                                                .lastNameController,
                                            labelText: "Last Name",
                                            preFixWidget: Icon(
                                              Icons.person_outline,
                                              color: context.greyTheme,
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return "Enter you Last Name";
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHeight(height: 16),
                                    AppTextFieldWithHeading(
                                      controller:
                                          authController.emailController,
                                      labelText: "Email",
                                      preFixWidget: Icon(
                                        Icons.email_outlined,
                                        color: context.greyTheme,
                                      ),
                                      keyboardType: TextInputType.emailAddress,
                                      textInputAction: TextInputAction.next,
                                      validator: _validateEmail,
                                    ),
                                    sizedBoxHeight(height: 16),
                                    AppTextFieldWithHeading(
                                      controller:
                                          authController.emailController,
                                      labelText: "Mobile Number",
                                      preFixWidget: Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.phone_outlined,
                                              color: context.greyTheme,
                                            ),
                                            sizedBoxWidth(width: 8),
                                            CustomText(
                                              "+91",
                                              style: Helper(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(fontSize: 13),
                                            ),
                                            sizedBoxWidth(width: 8),
                                            Container(
                                              height: 30,
                                              width: 1,
                                              color: context.borderColor,
                                            )
                                          ],
                                        ),
                                      ),
                                      keyboardType: TextInputType.phone,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        LengthLimitingTextInputFormatter(10),
                                      ],
                                      textInputAction: TextInputAction.next,
                                      validator: _validateMobile,
                                    ),

                                    const SizedBox(height: 16),

                                    // Password field.
                                    AppTextFieldWithHeading(
                                      controller:
                                          authController.passwordController,
                                      labelText: "Password",
                                      preFixWidget: Icon(
                                        Icons.lock_outline,
                                        color: context.greyTheme,
                                      ),
                                      keyboardType:
                                          TextInputType.visiblePassword,
                                      textInputAction: TextInputAction.done,
                                      obscureText: true,
                                      validator: _validatePassword,
                                      onFieldSubmitted: (_) {
                                        FocusScope.of(context).unfocus();
                                      },
                                    ),
                                    sizedBoxHeight(height: 16),

                                    AppTextFieldWithHeading(
                                      controller: authController
                                          .confirmPasswordController,
                                      labelText: "Confirm Password",
                                      preFixWidget: Icon(
                                        Icons.lock_outline,
                                        color: context.greyTheme,
                                      ),
                                      keyboardType:
                                          TextInputType.visiblePassword,
                                      textInputAction: TextInputAction.done,
                                      obscureText: true,
                                      validator: (value) {
                                        if (value == null ||
                                            value.trim().isEmpty) {
                                          return 'Please enter your password';
                                        }
                                        if (value !=
                                            authController
                                                .passwordController.text) {
                                          return 'Confirm password does not match';
                                        }

                                        return null;
                                      },
                                      onFieldSubmitted: (_) {
                                        FocusScope.of(context).unfocus();
                                      },
                                    ),

                                    const SizedBox(height: 20),

                                    // Login button.
                                    CustomButton(
                                      onTap: () {
                                        FocusScope.of(context).unfocus();

                                        if (_formKey.currentState!.validate()) {
                                          // Call your AuthController
                                          // login method here.
                                        }
                                      },
                                      title: "Register",
                                    ),

                                    const SizedBox(height: 16),

                                    OrContinueWidget(),

                                    const SizedBox(height: 16),

                                    // Google Register.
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
                                            "Already have an account? ",
                                            style: Helper(context)
                                                .textTheme
                                                .bodyMedium,
                                          ),
                                          CustomButton(
                                            type: ButtonType.tertiary,
                                            onTap: () {
                                              navigate(
                                                  context: context,
                                                  page: LoginScreen());
                                            },
                                            title: "Login",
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
      ),
    );
  }
}
