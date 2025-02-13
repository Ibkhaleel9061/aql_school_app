import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:machinetestlqal/screens/main_stream/main_streams.dart';

class AuthProvider with ChangeNotifier {
  //Controllers to get user input
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  // State variables
  bool _isLoading = false;
  String _errorMessage = '';
  // Getters for state variables
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Method to handle login
  Future<void> login(BuildContext context) async {
    // Validate inputs
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      _errorMessage = 'Please fill in all fields';
      showMessage(_errorMessage, context);
      notifyListeners();
      return;
    }

    try {
      final apiurl = Uri.parse(
          'https://entrance-test-api.datahex.co/api/v1/auth/login');
      final bodys = json.encode({
        'email': emailController.text.trim(),
        'password': passwordController.text.trim(),
      });
      // Set loading state
      _isLoading = true;
      notifyListeners();
      // Make POST request
      final response = await http.post(
        apiurl,
        headers: {'Content-Type': 'application/json'},
        body: bodys,
      );
      // Handle response
      if (response.statusCode == 200) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');

        // Successful login
        final responseData = json.decode(response.body);
        ;

        print('Login successful: $responseData');
        debugPrint('Password: ${passwordController.text}');
        // Navigate to Streams page
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => Streams()));
      } else {
        // Handle error
        final responseData = json.decode(response.body);
        _errorMessage =
            responseData['message'] ?? 'Login failed. Please try again.';
      }
      // Update state
      notifyListeners();
    } catch (error) {
      // Handle exceptions
      _errorMessage = 'An error occurred: $error';
       print('Error: $error');

    } finally {
      // Reset loading state
      _isLoading = false;
      notifyListeners();
    }
    // debugPrint('Email: ${emailController.text}');
    // debugPrint('Password: ${passwordController.text}');
  }

  void showMessage(String content, dynamic context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Sorry!"),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text("Ok"),
          ),
        ],
      ),
    );
  }
}
