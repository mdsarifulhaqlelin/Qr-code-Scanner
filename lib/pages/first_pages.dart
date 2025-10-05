import 'package:flutter/material.dart';
import 'package:qr_code_scann/pages/second_page.dart';

class FirstHomePage extends StatelessWidget {
  const FirstHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.orange,
          ),
          const Center(
            child: Image(
              image: AssetImage('images/main_logo.png'),
              width: 150,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),

          Positioned(bottom: 50,
          left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                child: Text("Go and enjoy our features for free \n and make your life easy with us.",
                textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context, MaterialPageRoute(builder: (context) => const SecondScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF333333), // button color
                    foregroundColor: Color(0xFFFFFFFF), // text color
                    padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  child: const Text (
                    "Let's Start",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}


