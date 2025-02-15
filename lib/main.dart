import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:machinetestlqal/provider/athu_provider.dart';
import 'package:machinetestlqal/provider/exam_result_provider.dart';
import 'package:machinetestlqal/screens/auth/sing_in.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'constants/colors.dart';
import 'constants/image.dart';
import 'screens/main_stream/main_streams.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ExameResultProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.xwhite,
          //app all text fonts
          textTheme: GoogleFonts.manropeTextTheme(
            Theme.of(context).textTheme,
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkToken();
    // Navigate to HomeScreen after 3 seconds
    Timer(const Duration(seconds: 10), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SignInPage()),
      );
    });
  }

  // Method to check token in SharedPreferences
  Future<void> checkToken() async {
    final prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('authToken');

    // Delay for splash screen effect
    await Future.delayed(const Duration(seconds: 3));

    // Check if token exists
    if (token != null && token.isNotEmpty) {
      debugPrint('Token success');//$token
      // Token found, navigate to Home Page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Streams()),
      );
    } else {
      // Token not found, navigate to Sign In Page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SignInPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: Container(
        child: Center(
          child: Image.asset(
            splshImg,
            width: 174,
            height: 59,
            // Adjust size as needed
          ),
        ),
      ),
    );
  }
}
