import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:machinetestlqal/constants/global_varible.dart';
import 'package:machinetestlqal/providers/athu_provider.dart';
import 'package:machinetestlqal/providers/exame_result_provider.dart';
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
        ChangeNotifierProvider(create: (_) => ExamResultProvider())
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
    // Navigate to HomeScreen after 3 seconds
    Timer(const Duration(seconds: 10), () {
      checkToken();
      Provider.of<ExamResultProvider>(context, listen: false).fetchExamResults();
      // );
    });
  }

  // Method to check token in get  SharedPreferences 
  Future<void> checkToken() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('authToken') ?? '';
    studentId = prefs.getString('authUserId') ?? '';
    userName = prefs.getString('authUserName') ?? '';
    userrole = prefs.getString('authUserRole') ?? '';

    // Delay for splash screen effect
    await Future.delayed(const Duration(seconds: 1));
    // Check if token exists
    if (token != '' && token.isNotEmpty) {
      debugPrint('***Token success***'); //$token
      debugPrint(token);
      debugPrint(studentId);
      debugPrint(userName);
      debugPrint(userrole);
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
