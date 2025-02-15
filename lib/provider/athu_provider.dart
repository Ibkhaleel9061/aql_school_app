import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:machinetestlqal/dataprint.dart';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../constants/api_urls.dart';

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

  // Declare an empty list
  List<String> userDetails = [];

  // Method to handle login
  Future<void> login(BuildContext context) async {
    // Add the data to the list
    
    // Clear error message

    // Datas  check inputs  value is there or not
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      _errorMessage = 'Please fill in all fields';
      showMessage(_errorMessage, context);
      notifyListeners();
      return;
    }

    try {
      // API url
      final apiurl = Uri.parse(ApiUrls.authlogin);
      //incert api data
      final bodys = json.encode({
        'email': emailController.text.trim(),
        'password': passwordController.text.trim(),
      });
      // Set loading state
      _isLoading = true;
      notifyListeners();
      // Make POST request to API
      final response = await http.post(
        apiurl,
        headers: {'Content-Type': 'application/json'},
        body: bodys,
      );
      // Handle response status
      if (response.statusCode == 200) {
        debugPrint('Login successful');
        final responseData = json.decode(response.body);
        // Save the token to SharedPreferences
        final token = responseData['token'];
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('authToken', token);
        // check response data
        if (responseData['success']) {
          //debugPrint('Token:-- ${responseData['token']}');
          // Get user data from response name & role
          final fullName = responseData['user']['fullName'] ?? 'No Name';
          final role = responseData['user']['userType']['role'] ?? 'No Role';
          // Add the data to the list
          userDetails = [fullName, role];

          
          // Print user name & role
          debugPrint('Full Name: $fullName');
          debugPrint('Role: $role');
        } else {
          debugPrint('Message:-- ${responseData['message']}');
        }

        //Navigate to Streams page
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => UserProfile( 
                      userDetails: userDetails,)));
      } else {
        // Handle error
        final responseData = json.decode(response.body);
        print('Login failed. Please try again');
        _errorMessage =
            responseData['message'] ?? 'Login failed. Please try again.';
      }
      // Update state
      notifyListeners();
    } catch (error) {
      // Handle exceptions
      _errorMessage = 'Login failed. Please check your credentials: $error';
      print(_errorMessage);
      notifyListeners();
    } finally {
      // Reset loading state
      _isLoading = false;
      notifyListeners();
    }
  }

  // Method to show error message pop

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
