import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';
import 'dart:async';

class VerificationScreen extends StatefulWidget {
  final String? verificationId;
  final String? phoneNumber;
  final String? email;
  final bool isEmail;

  VerificationScreen({
    this.verificationId,
    this.phoneNumber,
    this.email,
    this.isEmail = false,
  }) : assert((isEmail && email != null) ||
            (!isEmail && phoneNumber != null && verificationId != null));

  @override
  _VerificationScreenState createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final List<TextEditingController> _controllers =
      List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());
  final _formKey = GlobalKey<FormState>();
  int _timer = 60;
  late Timer _countdownTimer;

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
    if (_formKey.currentState!.validate()) {
      final String finalCode = _controllers.map((e) => e.text).join();

      if (widget.isEmail) {
        context.read<AuthVerificationBloc>().add(
              VerifyEmailOtp(finalCode),
            );
      } else {
        context.read<AuthVerificationBloc>().add(
              VerifyPhoneCode(widget.verificationId!, finalCode),
            );
      }
    }
  }

  void _resendCode(BuildContext context) {
    if (widget.isEmail && widget.email != null) {
      context.read<AuthVerificationBloc>().add(
            SendEmailOtp(widget.email!),
          );
    } else if (widget.phoneNumber != null) {
      context.read<AuthVerificationBloc>().add(
            ResendPhoneCode(widget.phoneNumber!),
          );
    }

    _startCountdown();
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
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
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
        ),
        body: SafeArea(
          child: AppPagePadding(
            child: BlocListener<AuthVerificationBloc, AuthVerificationState>(
              listener: (context, state) {
                if (state is AuthVerificationSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.message)),
                  );

                  Future.delayed(const Duration(seconds: 2), () {
                    if (mounted) {
                      Navigator.pushReplacementNamed(
                        context,
                        RoutesName.loginScreen,
                      );
                    }
                  });
                } else if (state is AuthVerificationCodeResent) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Verification code resent')),
                  );
                } else if (state is AuthVerificationFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.error)),
                  );
                }
              },
              child: BlocBuilder<AuthVerificationBloc, AuthVerificationState>(
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      const Text(
                        "OTP Verification",
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Enter the OTP sent to ${widget.isEmail ? widget.email : widget.phoneNumber}",
                        style: const TextStyle(
                            fontSize: 16, color: AppColors.textColor),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
                      Form(
                        key: _formKey,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(4, (index) {
                            return SizedBox(
                              width: 50,
                              child: CustomTextField(
                                  controller: _controllers[index],
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Please enter a OTP";
                                    }
                                    return null;
                                  },
                                  onChanged: (value) =>
                                      _onOtpEntered(index, value),
                                  keyboardType: TextInputType.number,
                                  obscureText: true),
                            );
                          }),
                        ),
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
                            color: _timer == 0
                                ? AppColors.primaryColor
                                : AppColors.errorColor,
                            decoration:
                                _timer == 0 ? TextDecoration.underline : null,
                          ),
                        ),
                      ),
                      const Spacer(),
                      if (state is AuthVerificationLoading)
                        AppLoadingIndicator()
                      else
                        CustomButton(
                          text: "Verify",
                          onPressed: () => _verifyCode(context),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
