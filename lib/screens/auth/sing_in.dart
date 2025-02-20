import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:machinetestlqal/constants/icons.dart';
import 'package:machinetestlqal/providers/athu_provider.dart';

import 'package:machinetestlqal/widgets/button.dart';
import 'package:provider/provider.dart';

import '../../constants/image.dart';
import '../../constants/colors.dart';
import 'sign_up.dart';

class SignInPage extends StatelessWidget {
  SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        // Background Layer
        Align(
          alignment: Alignment.topCenter,
          child: Image.asset(
            Sing_background,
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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            decoration: const BoxDecoration(
              color: AppColors.xwhite,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Column(
                    // Use Column to stack text vertically
                    crossAxisAlignment:
                        CrossAxisAlignment.start, // Align text to the left
                    children: [
                      const Text(
                        'Sign in',
                        style: TextStyle(
                          fontSize: 28.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(
                          height: 8.0), // Add trailing dot for double literal
                      Text(
                        'Please enter the details\nbelow to continue',
                        style: TextStyle(
                          fontSize: 16.0,
                          color: AppColors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                // Email Field
                Consumer<AuthProvider>(builder: (context, data, child) {
                  return Column(
                    children: [
                      TextField(
                        controller: data.emailController,
                        decoration: InputDecoration(
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: SvgPicture.asset(
                              emailIcon,
                              height: 22,
                              width: 22,
                            ),
                          ),
                          hintText: 'Email ID',
                          hintStyle:
                              TextStyle(color: Colors.grey, fontSize: 25),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black12,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.black12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 15.0, vertical: 15.0),
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Password Field
                      TextField(
                        controller: data.passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: SvgPicture.asset(
                              passwordIcon,
                              height: 22,
                              width: 22,
                            ),
                          ),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(19.0),
                            child: SvgPicture.asset(
                              hideIcon,
                              height: 17,
                              width: 17,
                            ),
                          ),
                          hintText: 'Password',
                          hintStyle:
                              TextStyle(color: Colors.grey, fontSize: 25),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.black12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 15.0, vertical: 15.0),
                        ),
                      ),
                      const SizedBox(height: 43),
                      SinButton(
                        text: 'Sing in',
                        onPressed: () {
                          final authProvider = Provider.of<AuthProvider>(context, listen: false);
                          authProvider.login(context);
                          // Clear text fields
                          data.emailController.clear();
                          data.passwordController.clear();
                          print('button clicked');
                        },
                      ),

                      const SizedBox(height: 60),
                      
                    ],
                  );
                }),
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
                        style: TextStyle(
                          color: AppColors.grey,
                          fontSize: 19,
                        ),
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
    ));
  }
}
