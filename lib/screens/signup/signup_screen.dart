import 'package:flutter/material.dart';
import 'package:workdone/screens/signup/signup_controller.dart';
import 'package:workdone/values/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../core/router.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupState();
}

class _SignupState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SignupController(context),
      child: Consumer<SignupController>(builder: (context, model, child) {
        return Scaffold(
          body: Container(
            // decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  const SizedBox(height: 48.0),
                  Text(
                    'Join workdone',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 24),
                  ),
                  const SizedBox(height: 5.0),
                  Text(
                    'Create your account and manage ticket on the go',
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        color: Colors.black, fontWeight: FontWeight.w400),
                  ),
                  const SizedBox(height: 28.0),
                  Text(
                    'Company Name',
                    style: Theme.of(context).textTheme.bodyLarge!,
                  ),
                  const SizedBox(height: 12.0),
                  TextField(
                    autofocus: true,
                    controller: model.fullNameController,
                    keyboardType: TextInputType.text,
                    style: const TextStyle(fontSize: 16),
                    decoration: const InputDecoration(
                      hintText: '',
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primaryColor),
                          borderRadius: BorderRadius.all(Radius.circular(30))),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.primaryColor),
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                      ),
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 24.0, vertical: 18.0),
                    ),
                  ),
                  const SizedBox(height: 18.0),
                  Text(
                    'Contact person name',
                    style: Theme.of(context).textTheme.bodyLarge!,
                  ),
                  const SizedBox(height: 12.0),
                  TextField(
                    autofocus: true,
                    controller: model.contactPersonController,
                    keyboardType: TextInputType.text,
                    style: const TextStyle(fontSize: 16),
                    decoration: const InputDecoration(
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primaryColor),
                          borderRadius: BorderRadius.all(Radius.circular(30))),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.primaryColor),
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                      ),
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 24.0, vertical: 18.0),
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  Text(
                    'Your mobile number',
                    style: Theme.of(context).textTheme.bodyLarge!,
                  ),
                  const SizedBox(height: 12.0),
                  TextField(
                    autofocus: true,
                    controller: model.mobileNumberController,
                    keyboardType: TextInputType.number,
                    maxLength: 10,
                    style: const TextStyle(fontSize: 16),
                    decoration: const InputDecoration(
                      hintText: 'XXXXXXXXXX',
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primaryColor),
                          borderRadius: BorderRadius.all(Radius.circular(30))),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.primaryColor),
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                      ),
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 24.0, vertical: 18.0),
                    ),
                  ),
                  Text(
                    'Email ID',
                    style: Theme.of(context).textTheme.bodyLarge!,
                  ),
                  const SizedBox(height: 12.0),
                  TextField(
                    autofocus: true,
                    controller: model.emailController,
                    keyboardType: TextInputType.emailAddress,
                    style: const TextStyle(fontSize: 16),
                    decoration: const InputDecoration(
                      hintText: '',
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primaryColor),
                          borderRadius: BorderRadius.all(Radius.circular(30))),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.primaryColor),
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                      ),
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 24.0, vertical: 18.0),
                    ),
                  ),
                  const SizedBox(height: 18.0),
                  if (model.isOtpSent)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Enter OTP',
                          style: Theme.of(context).textTheme.bodyLarge!,
                        ),
                        const SizedBox(height: 8.0),
                        TextField(
                          autofocus: true,
                          controller: model.otpTxtEdtCtrl,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(fontSize: 16),
                          decoration: const InputDecoration(
                            hintText: 'XXXX',
                            enabledBorder: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.primaryColor),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.primaryColor),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30)),
                            ),
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 24.0, vertical: 18.0),
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 24.0),
                  InkWell(
                    onTap: () async {
                      var result = await model.register();
                      if (result is bool && result == true) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Registered successful'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          context.pop();
                        }
                      } else {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  Text('${result ?? 'Login Successfully'}'),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        }
                      }
                    },
                    child: Container(
                      height: 50,
                      decoration: const BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.all(Radius.circular(30))),
                      child: Center(
                        child: model.isLoading
                            ? const SizedBox(
                                height: 16.0,
                                width: 16.0,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.0,
                                  color: AppColors.white,
                                ),
                              )
                            : Text(
                                model.isOtpSent ? 'Verify & Login' : 'Register',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge!
                                    .copyWith(color: AppColors.white),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24.0),
                  Center(
                    child: Text(
                      "Already have an account?",
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  InkWell(
                    onTap: () => context.push('/login'),
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                          color: AppColors.primaryColor.withOpacity(0.2),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(30))),
                      child: Center(
                        child: Text(
                          "Login",
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge!
                              .copyWith(color: AppColors.primaryColor),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  snackBar(String? message) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message!),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
