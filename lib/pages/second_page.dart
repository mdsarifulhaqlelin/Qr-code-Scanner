import 'package:flutter/material.dart';
import 'package:qr_code_scann/services/api_service.dart';

import '../screen/document_screen.dart'; // document_screen.dart

// Second Screen
class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange, // Orange Background
      appBar: AppBar(title: const Text('Second Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Vertical center
          crossAxisAlignment: CrossAxisAlignment.center, // Horizontal center
          children: [
            // Company Logo
            Image.asset(
              'company_logo/company_logo.png', // তোমার logo path
              width: 350,
              height: 120,
            ),

            const SizedBox(height: 40),

            // First Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DocumentScreen(),
                  ), // document_screen.dart
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF333333), // button color
                foregroundColor: Color(0xFFFFFFFF), // text color
                padding: const EdgeInsets.symmetric(
                  horizontal: 80,
                  vertical: 25,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("QR Code Scan"),
            ),

            const SizedBox(height: 20),

            // Second Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const VerificationScreen(),
                  ), // document_screen.dart
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF333333), // button color
                foregroundColor: Color(0xFFFFFFFF), // text color
                padding: const EdgeInsets.symmetric(
                  horizontal: 95,
                  vertical: 25,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("UIN + Mobile"),
            ),
          ],
        ),
      ),
    );
  }
}
