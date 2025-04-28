import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/export.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final RegExp emailRegex =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');
  final RegExp mobileRegex = RegExp(r'^\+\d{1,14}$');

  String? _validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.emailOrMobile;
    }

    if (!emailRegex.hasMatch(value) && !mobileRegex.hasMatch(value)) {
      return AppStrings.validEmailOrMobile;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AuthVerificationBloc(authRepository: AuthRepository()),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.translucent,
        child: Scaffold(
          backgroundColor: AppColors.backgroundColor,
          appBar: AppBar(
            backgroundColor: AppColors.backgroundColor,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.textColor),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            behavior: HitTestBehavior.translucent,
            child: SafeArea(
              child: AppPagePadding(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        AppStrings.forgotPasswordTitle,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        AppStrings.itHappens,
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.textColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        AppStrings.addressAssociated,
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.textColor,
                        ),
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        AppStrings.emailMobile,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textColor,
                        ),
                      ),
                      CustomTextField(
                        controller: _controller,
                        validator: _validateInput,
                      ),
                      const Spacer(),
                      BlocConsumer<AuthVerificationBloc, AuthVerificationState>(
                        listener: (context, state) {
                          if (state is AuthVerificationCodeSent) {
                            Navigator.pushNamed(
                              context,
                              RoutesName.verificationScreen,
                              arguments: {
                                'verificationId': state.verificationId,
                                'phoneNumber': _controller.text.toString(),
                              },
                            );
                          } else if (state is AuthVerificationSuccess) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(state.message)),
                            );
                          } else if (state is AuthVerificationFailure) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(state.error)),
                            );
                          }
                        },
                        builder: (context, state) {
                          if (state is AuthVerificationLoading) {
                            return CircularProgressIndicator();
                          }
                          return CustomButton(
                            text: AppStrings.submit,
                            onPressed: () {
                              if (_formKey.currentState?.validate() ?? false) {
                                String input = _controller.text.trim();
                                if (mobileRegex.hasMatch(input)) {
                                  context
                                      .read<AuthVerificationBloc>()
                                      .add(SendVerificationCode(input));
                                } else if (emailRegex.hasMatch(input)) {
                                  context
                                      .read<AuthVerificationBloc>()
                                      .add(SendPasswordResetEmail(input));
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(AppStrings.invalidInput)),
                                  );
                                }
                              }
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
