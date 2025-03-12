
import 'dart:developer' as developer;
import 'package:news_app/export.dart';
import 'package:news_app/features/data/repository/auth_repository_impl.dart';
import 'dart:async';



class VerificationScreen extends StatefulWidget {
  final String verificationId;
  final String phoneNumber;
  VerificationScreen({required this.verificationId,required this.phoneNumber});
  @override
  _VerificationScreenState createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final List<TextEditingController> _controllers =
      List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());
  int _timer = 60;
  late Timer _countdownTimer;
  bool _isVerifyButtonVisible = true;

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
        _countdownTimer.cancel();
      }
    });
  }
  void _verifyCode(BuildContext context) {
    final code = _controllers.map((controller) => controller.text).join();
    context.read<VerificationBloc>().add(VerifyCode(widget.verificationId, code));
  }

  void _resendCode(BuildContext context) {
    context.read<VerificationBloc>().add(ResendCode(widget.phoneNumber));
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
      _isVerifyButtonVisible =
          _controllers.every((controller) => controller.text.isNotEmpty);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerificationBloc(authRepository: AuthRepository()),
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          backgroundColor: AppColors.backgroundColor,
          elevation: 0,
        ),
        body: BlocListener<VerificationBloc, VerificationState>(
          listener: (context, state) {
            if (state is VerificationSuccess) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LoginScreen(),
                ),
              );
            } else if (state is VerificationFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error)),
              );
            }
          },
          child: BlocBuilder<VerificationBloc, VerificationState>(
            builder: (context, state) {
              return Padding(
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
                    Text(
                      "Enter the OTP sent to ${widget.phoneNumber}",
                      style: const TextStyle(
                          fontSize: 16, color: AppColors.textColor),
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
                              _resendCode(context);
                            }
                          : null,
                      child: Text(
                        _timer > 0
                            ? "Resend code in $_timer s"
                            : "Resend Code",
                        style: TextStyle(
                          fontSize: 16,
                          color: _timer == 0 ? AppColors.primaryColor : AppColors.errorColor,
                          decoration: _timer == 0 ? TextDecoration.underline : null,
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (state is VerificationLoading)
                      CircularProgressIndicator()
                    else
                      CustomButton(
                        text: "Verify",
                        onPressed: () => _verifyCode(context),
                      ),
                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}