import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController uinController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  bool isLoading = false;

  Future<void> verifyUinAndMobile() async {
    String uin = uinController.text.trim();
    String mobile = mobileController.text.trim();

    if (uin.isEmpty || mobile.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("UIN এবং Mobile দিতে হবে!")));
      return;
    }

    setState(() => isLoading = true);

    try {
      /// Step 1: Verify UIN + Mobile API
      final response = await http.post(
        Uri.parse("https://your-backend.com/api/verify"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"uin": uin, "mobile": mobile}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["success"] == true) {
          /// Step 2: OTP Send API
          final otpResponse = await http.post(
            Uri.parse("https://your-backend.com/api/send-otp"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({"mobile": mobile}),
          );

          if (otpResponse.statusCode == 200) {
            if (!mounted) return;
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("OTP পাঠানো হয়েছে!")));
          } else {
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("OTP পাঠাতে সমস্যা হয়েছে")),
            );
          }
        } else {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("UIN এবং Mobile মেলেনি")),
          );
        }
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Server error হয়েছে")));
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("UIN এবং Mobile মেলেনি"))); //
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange, // পুরো ব্যাকগ্রাউন্ড কমলা

      appBar: AppBar(
        title: const Text("Verification"),
        backgroundColor: Colors.orange,
        elevation: 0,
        foregroundColor: Colors.white, // AppBar লেখা সাদা
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: uinController,
                style: const TextStyle(color: Colors.white), // ইনপুট সাদা
                decoration: InputDecoration(
                  labelText: "UIN",
                  labelStyle: const TextStyle(color: Colors.white),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: mobileController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Mobile",
                  labelStyle: const TextStyle(color: Colors.white),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 25),
              isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                  : ElevatedButton(
                      onPressed: verifyUinAndMobile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF333333),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 25),
                        textStyle: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text("Verify"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
