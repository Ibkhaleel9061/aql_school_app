import 'package:flutter/material.dart';
import 'package:machinetestlqal/constants/global_varible.dart';
import 'package:machinetestlqal/screens/auth/sing_in.dart';


class UserProfile extends StatelessWidget {
  

  // Constructor to receive data
  const UserProfile({Key? key, }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Profile'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Name:$userName',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Role: $userrole',
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),
            ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => SignInPage()),
                  );
                },
                child: Text("strema page go"))
          ],
        ),
      ),
    );
  }
}
