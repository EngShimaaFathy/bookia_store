import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController _otpController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    // تصميم الخانات
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(
        fontSize: 20,
        color: Colors.black,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("OTP Verification",style: TextStyle(color: Colors.white),),
        backgroundColor: Color(0xFFBFA054),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Enter verfication code sent we just sent on email '),
            SizedBox(height: 20,),
            const Text(
              "Enter the 6-digit OTP sent to your phone",
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // OTP Input
            Pinput(
              length: 6,
              controller: _otpController,
              focusNode: _focusNode,
              defaultPinTheme: defaultPinTheme,
              onCompleted: (pin) {
                print("OTP Entered: $pin");
              },
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFBFA054),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                String otp = _otpController.text;
                if (otp.length == 6) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("OTP Verified: $otp")),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please enter 6 digits")),
                  );
                }
              },
              child: const Text("Verify OTP",style: TextStyle(color:Colors.white),),
            ),
          ],
        ),
      ),
    );
  }
}
