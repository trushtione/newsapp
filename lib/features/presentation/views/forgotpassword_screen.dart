import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/Widgets/custom_text_field.dart';
class forgotpassword_screen extends StatefulWidget {
  const forgotpassword_screen({super.key});

  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<forgotpassword_screen> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  
  String? _validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter email or mobile number'; 
    }

    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');
    final mobileRegex = RegExp(r'^\+?[1-9]\d{1,14}$');

    if (!emailRegex.hasMatch(value) && !mobileRegex.hasMatch(value)) {
      return 'Please enter a valid email or mobile number'; 
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Forgot\nPassword ?",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Don’t worry! It happens. Please enter the",
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 27, 27, 27),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "address associated with your account.",
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 27, 27, 27),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                "Email ID / Mobile number",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
              CustomTextField(controller: TextEditingController(), validator: (_validateInput){
                if (_validateInput == null || _validateInput.isEmpty) {
                  return 'Please enter email or mobile number'; 
                }
                final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');
                final mobileRegex = RegExp(r'^\+?[1-9]\d{1,14}$');
                if (!emailRegex.hasMatch(_validateInput) && !mobileRegex.hasMatch(_validateInput)) {
                  return 'Please enter a valid email or mobile number'; 
                }
                return null;
              }),
              // const SizedBox(height: 8),
              // TextFormField(
              //   controller: _controller,
              //   decoration: InputDecoration(
              //     hintText: 'Enter Email ID or Mobile number',
              //     border: OutlineInputBorder(
              //       borderRadius: BorderRadius.circular(8.0),
              //     ),
              //   ),
              //   validator: _validateInput,
              // ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,),
              CustomButton(text: "Submit", onPressed: ()async{
                if (_formKey.currentState?.validate() ?? false) {
                  await FirebaseAuth.instance.verifyPhoneNumber(
                    verificationCompleted: (PhoneAuthCredential credential) {},
                    verificationFailed: (FirebaseAuthException ex) {},
                    codeSent: (String verificationId, int? resendToken) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => verification_screen(verificationId: 'verificationId',),
                        ),
                      );
                    },
                    codeAutoRetrievalTimeout: (String verificationId) {},
                    phoneNumber: _controller.text.toString(),
                  );
                }
              }),
              // const Spacer(),
              // SizedBox(
              //   width: double.infinity,
              //   height: 50,
              //   child: ElevatedButton(
              //     onPressed: () async {
              //       if (_formKey.currentState?.validate() ?? false) {
              //         await FirebaseAuth.instance.verifyPhoneNumber(
              //           verificationCompleted: (PhoneAuthCredential credential) {},
              //           verificationFailed: (FirebaseAuthException ex) {},
              //           codeSent: (String verificationId, int? resendToken) {
              //             Navigator.push(
              //               context,
              //               MaterialPageRoute(
              //                 builder: (context) => verification_screen(verificationId: 'verificationId',),
              //               ),
              //             );
              //           },
              //           codeAutoRetrievalTimeout: (String verificationId) {},
              //           phoneNumber: _controller.text.toString(),
              //         );
              //       }
              //     },
              //     style: ElevatedButton.styleFrom(
              //       backgroundColor: Colors.blue,
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(10),
              //       ),
              //     ),
              //     child: const Text(
              //       "Submit",
              //       style: TextStyle(
              //         fontSize: 16,
              //         fontWeight: FontWeight.bold,
              //         color: Colors.white,
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
