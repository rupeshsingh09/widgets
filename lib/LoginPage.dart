import 'package:flutter/material.dart';
import 'package:flutter_rs/Homepage.dart';
import 'package:flutter_rs/main.dart';
import 'package:shared_preferences/shared_preferences.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Page',
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController uNameController = TextEditingController();
  TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Page'),
      ),

    body: Padding(
    padding: const EdgeInsets.all(21.0),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Icon(Icons.account_circle,
            size: 100,
            color: Colors.blue,
            ),
      ),
    const SizedBox(height: 20),

    TextField(
    controller: uNameController,
    decoration: InputDecoration(
    label:  Text("Email"),
    border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    )
    ),
    ),

     SizedBox(height: 11),

    // Password Field
    TextField(
    controller: passController,
    decoration: InputDecoration(
    label: Text("Password"),
    border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    ),
    ),
    ),
      SizedBox(
        height: 10,
      ),
      ElevatedButton(onPressed: () async {
        var sharedPref = await SharedPreferences.getInstance();
        sharedPref.setBool(HomepageState.KEYLOGIN, true);

        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => Homepage(),));
        }, child: Text('Login', style: TextStyle(color: Colors.yellow, fontSize: 50),))
    ],
    ),
    )
    );
  }
}
