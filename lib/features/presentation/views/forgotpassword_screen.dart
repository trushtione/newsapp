import 'package:news_app/export.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter email or mobile number';
    }

    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');
    final mobileRegex = RegExp(r'^\+?[1-9]\d{1,14}$');

    if (!emailRegex.hasMatch(value) && !mobileRegex.hasMatch(value)) {
      return 'Please enter a valid email or mobile number';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textColor),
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
                  color: AppColors.textColor,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Don’t worry! It happens. Please enter the",
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textColor,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "address associated with your account.",
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textColor,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                "Email ID / Mobile number",
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textColor,
                ),
              ),
              CustomTextField(
                  controller: TextEditingController(),
                  validator: _validateInput,
                  // validator: (_validateInput) {
                  //   if (_validateInput == null || _validateInput.isEmpty) {
                  //     return 'Please enter email or mobile number';
                  //   }
                  //   final emailRegex = RegExp(
                  //       r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');
                  //   final mobileRegex = RegExp(r'^\+?[1-9]\d{1,14}$');
                  //   if (!emailRegex.hasMatch(_validateInput) &&
                  //       !mobileRegex.hasMatch(_validateInput)) {
                  //     return 'Please enter a valid email or mobile number';
                  //   }
                  //   return null;
                  // }),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
              ),
              CustomButton(
                  text: "Submit",
                  onPressed: () async {
                    if (_formKey.currentState?.validate() ?? false) {
                      await FirebaseAuth.instance.verifyPhoneNumber(
                        verificationCompleted:
                            (PhoneAuthCredential credential) {},
                        verificationFailed: (FirebaseAuthException ex) {},
                        codeSent: (String verificationId, int? resendToken) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VerificationScreen(
                                verificationId: 'verificationId', phoneNumber: '',
                              ),
                            ),
                          );
                        },
                        codeAutoRetrievalTimeout: (String verificationId) {},
                        phoneNumber: _controller.text.toString(),
                      );
                    }
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
