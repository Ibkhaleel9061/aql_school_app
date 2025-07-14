
import 'package:aql_school_app/screens/auth/widget/stringcolor.dart';
import 'package:aql_school_app/screens/main_stream/main_streams.dart';
import 'package:aql_school_app/widgets/button.dart';
import 'package:flutter/material.dart';

import '../../constants/image.dart';
import '../../constants/colors.dart';

class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});

  // Controllers for user input
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController educationController = TextEditingController();
  final TextEditingController educationController2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // Background Layer
            Align(
              alignment: Alignment.topCenter,
              child: Image.asset(
                AppImages.signBackground, // Fixed typo
                fit: BoxFit.cover,
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.7,
              ),
            ),

            // Foreground Layers
            Container(
              margin: const EdgeInsets.only(
                top: 550,
              ),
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
                  const Text(
                    'Create Account',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Please enter the details\nbelow to continue',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.grey,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Name Field
                  HighlightLastLetter(
                      text: 'Your Name*',
                      lastLetterColor: AppColors.red,
                      defaultTextColor: AppColors.black),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: nameController,
                    hinttext: 'Name',
                  ),

                  const SizedBox(height: 20),

                  // Email Field
                  HighlightLastLetter(
                      text: 'Email address*',
                      lastLetterColor: AppColors.red,
                      defaultTextColor: AppColors.black),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: emailController,
                    hinttext: 'Email ID',
                  ),

                  const SizedBox(height: 20),

                  // Mobile Number Field
                  HighlightLastLetter(
                      text: 'Phone Number*',
                      lastLetterColor: AppColors.red,
                      defaultTextColor: AppColors.black),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: mobileController,
                    hinttext: 'Mobile Number',
                  ),

                  const SizedBox(height: 20),
                  // Education Field
                  HighlightLastLetter(
                      text: 'Education*',
                      lastLetterColor: AppColors.red,
                      defaultTextColor: AppColors.black),
                  const SizedBox(height: 8),

                  _buildTextField(
                    controller: educationController,
                    hinttext: 'Education',
                  ),
                  const SizedBox(height: 20),

                  // Education Field
                  HighlightLastLetter(
                      text: 'Education*',
                      lastLetterColor: AppColors.red,
                      defaultTextColor: AppColors.black),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: educationController2,
                    hinttext: 'Education',
                  ),
                  const SizedBox(height: 20),
                  // Sign-In Button
                  SinButton(
                      text: 'Sing Up',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Streams()),
                        );
                      }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper Method for TextField
  Widget _buildTextField({
    required TextEditingController controller,
    required String hinttext,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hinttext,
        hintStyle: const TextStyle(color: AppColors.grey, fontSize: 19),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 18.0, vertical: 18.0),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black12),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.black12),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
