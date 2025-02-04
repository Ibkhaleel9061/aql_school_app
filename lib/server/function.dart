import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:machinetestlqal/screens/main_stream/main_streams.dart';

// Function to handle API call
Future<void> signIn(BuildContext context, TextEditingController emailController,
    TextEditingController passwordController) async {
  const String url =
      "https://online-entrance-test-api-umxbq.ondigitalocean.app/api/v1/auth/login";

  // Get input values
  String email = emailController.text.trim();
  String password = passwordController.text.trim();

  // Show a loading indicator
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return const Center(child: CircularProgressIndicator());
    },
  );

  try {
    // Make the POST request
    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    // Handle the response
    if (response.statusCode == 200) {
      // Parse the response body
      var data = jsonDecode(response.body);
      // Handle successful login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Streams()),
      );
    } else {
      // Handle error response
      Navigator.of(context).pop(); // Close the loading indicator
      // Show an error message
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Error'),
            content: Text('Login failed. Please try again.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('OK'),
              ),
            ],
          );
        },
      );
    }
  } catch (e) {
    // Handle exceptions
    Navigator.of(context).pop(); // Close the loading indicator
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Error'),
          content: Text('An error occurred. Please try again.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }
}



 //Function to handle API call
  