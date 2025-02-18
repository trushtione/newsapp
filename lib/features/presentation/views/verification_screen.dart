import 'dart:math';
import 'dart:developer' as developer;
import 'package:news_app/export.dart';
import 'dart:async';


class verification_screen extends StatefulWidget {
  String verificationId;
  verification_screen({required this.verificationId});
  @override
  _VerificationScreenState createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<verification_screen> {
  final List<TextEditingController> _controllers = List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());
  int _timer = 60;
  late Timer _countdownTimer;
  bool _isVerifyButtonVisible = false;
 
  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _countdownTimer.cancel();
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _startCountdown() {
    _timer = 60; 
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timer > 0) {
        setState(() {
          _timer--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _onOtpEntered(int index, String value) {
    if (value.isNotEmpty) {
      if (index < _focusNodes.length - 1) {
        FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
      } else {
        FocusScope.of(context).unfocus();
      }
    } else if (index > 0) {
      FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
    }

    setState(() {
      _isVerifyButtonVisible = _controllers.every((controller) => controller.text.isNotEmpty);
    });
  }

  // void _validateOtp() {
  //   String otp = _controllers.map((controller) => controller.text).join();
  //   if (otp == "0000") {
  //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
  //       content: Text("OTP Verified Successfully"),
  //       backgroundColor: Colors.green,
  //     ));
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
  //       content: Text("Invalid OTP"),
  //       backgroundColor: Colors.red,
  //     ));
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Text(
              "OTP Verification",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Enter the OTP sent to +67-1234-5678-9",
              style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 23, 23, 23)),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(4, (index) {
                return SizedBox(
                  width: 50,
                  child: TextField(
                    controller: _controllers[index],
                    focusNode: _focusNodes[index],
                    maxLength: 1,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      counterText: "",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (value) => _onOtpEntered(index, value),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: _timer == 0
                  ? () {
                      setState(() {
                        _startCountdown();
                      });
                    }
                  : null,
              child: Text(
                "Resend code in $_timer s",
                style: TextStyle(
                  fontSize: 16,
                  color: _timer == 0 ? Color(0xFF1877F2) : Colors.red,
                  decoration: _timer == 0 ? TextDecoration.underline : null,
                ),
              ),
            ),
            const Spacer(),
            CustomButton(text: "Verify", onPressed: ()async{
              try {
                PhoneAuthCredential credential = PhoneAuthProvider.credential(verificationId: widget.verificationId, smsCode: _controllers.map((controller) => controller.text).join());
                await FirebaseAuth.instance.signInWithCredential(credential);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Login_Screen(),
                  ),
                );
              } catch (ex) {
                developer.log(ex.toString());
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text("Verification failed. Please try again."),
                  backgroundColor: Colors.red,
                ));
              }

            }),
            // if (_isVerifyButtonVisible)
            //   ElevatedButton(
            //     onPressed: ()async { 
            //     try {
            //       PhoneAuthCredential credential = await PhoneAuthProvider.credential(verificationId: widget.verificationId, smsCode: _controllers.map((controller) => controller.text).join());
            //       await FirebaseAuth.instance.signInWithCredential(credential);
            //       Navigator.push(
            //         context,
            //         MaterialPageRoute(
            //           builder: (context) => Login_Screen(),
            //         ),
            //       );
            //     } catch (ex) {
            //       developer.log(ex.toString());
            //       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            //         content: Text("Verification failed. Please try again."),
            //         backgroundColor: Colors.red,
            //       ));
            //     }
            //     },
            //     style: ElevatedButton.styleFrom(
            //       minimumSize: const Size(double.infinity, 50),
            //       backgroundColor: Color(0xFF1877F2),
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(10),
            //       ),
            //     ),
            //     child: GestureDetector(
            //       onTap: () {
            //         Navigator.push(
            //           context,
            //           MaterialPageRoute(
            //             builder: (context) => reset_password_screen(),
            //           ),
            //         );
            //       },
            //       child: const Text(
            //         "Verify",
            //         style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            //       ),
            //     ),
            //   ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
