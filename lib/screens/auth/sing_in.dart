import 'package:aql_school_app/components/text_field.dart';
import 'package:aql_school_app/constants/icons.dart';
import 'package:aql_school_app/providers/athu_provider.dart';
import 'package:aql_school_app/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../constants/image.dart';
import '../../constants/colors.dart';
import 'sign_up.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  // Default credentials
  final String _defaultEmail = 'abdulsalam74@hotmail.com';
  final String _defaultPassword = 'Pachoos11-';

  @override
  void initState() {
    super.initState();
    // Initialize default values after the widget is mounted
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      authProvider.emailController.text = _defaultEmail;
      authProvider.passwordController.text = _defaultPassword;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Layer
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset(
              AppImages.signBackground,
              fit: BoxFit.cover,
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.6,
            ),
          ),

          // Foreground Layers
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              height: 460,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              decoration: const BoxDecoration(
                color: AppColors.xwhite,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Sign in',
                          style: TextStyle(
                            fontSize: 28.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          'Please enter the details\nbelow to continue',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  // Form Fields
                  Consumer<AuthProvider>(
                    builder: (context, authProvider, child) {
                      return Column(
                        children: [
                          XTextField(
                            controller: authProvider.emailController,
                            hintText: 'Email ID',
                            prefixIconPath: AppIcons.emailIcon,
                          ),
                          const SizedBox(height: 20),
                          XTextField(
                            controller: authProvider.passwordController,
                            hintText: 'Password',
                            obscureText: authProvider.obscurePassword,
                            prefixIconPath: AppIcons.passwordIcon,
                            suffixIconPath: authProvider.obscurePassword
                                ? AppIcons.hideIcon
                                : AppIcons.showIcon,
                            onSuffixIconPressed: () {
                              authProvider.togglePasswordVisibility();
                            },
                          ),
                          const SizedBox(height: 30),

                          SinButton(
                            text: 'Sign in',
                            onPressed: () {
                              authProvider.login(context).then((_) {
                                // Only clear fields if login was successful
                                if (!authProvider.isLoading &&
                                    authProvider.errorMessage.isEmpty) {
                                  authProvider.emailController.clear();
                                  authProvider.passwordController.clear();
                                }
                              });
                            },
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 50),
                  // Sign-Up Link
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SignUpPage()),
                        );
                      },
                      child: const Text.rich(
                        TextSpan(
                          text: "Don't have an account? ",
                          style: TextStyle(color: AppColors.grey, fontSize: 14),
                          children: [
                            TextSpan(
                              text: 'Sign up',
                              style: TextStyle(
                                color: AppColors.link,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
