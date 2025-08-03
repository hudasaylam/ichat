import 'package:flutter/material.dart';
import 'package:ichat/screens/registration_screen.dart';
import 'package:ichat/screens/signin_screen.dart';
import 'package:ichat/widgets/buttons/MainButton.dart';

class WelcomeScreen extends StatefulWidget {
  static const screenRoute = 'Welcome_Screen';
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                SizedBox(
                  height: 100,
                  width: 300,
                  child: Image.asset('images/logo.png'),
                ),

                Text(
                  'iChat',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color: const Color.fromARGB(255, 1, 39, 70),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            //for any shape we want
            Button(
              color: const Color.fromARGB(255, 200, 90, 187),
              title: 'sign in',
              onPressed: () {
                Navigator.pushNamed(context, SigninScreen.screenRoute);
              },
            ),
            Button(
              color: const Color.fromARGB(255, 1, 39, 70),
              onPressed: () {
                Navigator.pushNamed(context, RegistrationScreen.screenRoute);
              },
              title: 'register',
            ),
          ],
        ),
      ),
    );
  }
}
