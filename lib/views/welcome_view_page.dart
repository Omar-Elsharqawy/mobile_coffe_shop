import 'package:flutter/material.dart';
import 'package:mobile_coffee_shop/my_genral_button.dart';
import 'package:mobile_coffee_shop/theme/app_theme.dart';
import 'package:mobile_coffee_shop/views/home_view.dart';

class WelcomeViewPage extends StatelessWidget {
  const WelcomeViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: SizedBox(
              width: double.infinity,
              child: Image.asset(
                'assets/coffee6.jpeg',
                fit: BoxFit.cover,
              ),
            ),
          ),

          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.black,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Fall in Love with\nCoffee in Blissful Delight!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'Welcome to our cozy coffee corner, where\n every cup is a delightful experience for you.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: MyColor.subTitleText,
                    ),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: MyGenralButton(
                      name: 'Get Started',
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                         MaterialPageRoute(builder: (context) => HomeView(),),
                            (context) => false,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}