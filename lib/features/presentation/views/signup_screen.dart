import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/export.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignupScreen> {
  final String emailPattern = r'^[^@]+@[^@]+\.[^@]+$';
  final String passwordPattern =
      r'^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$';

  final TextEditingController _emailidController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textColor),
            onPressed: () {
              Navigator.pushReplacementNamed(context, RoutesName.loginScreen);
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(24.0, 0.0, 24.0, 8.0),
          child: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthSuccess ||
                  state is AuthGoogleSuccess ||
                  state is AuthProfileIncomplete) {
                setState(() {
                  isLoading = false;
                });
                Navigator.pushReplacementNamed(
                    context, RoutesName.selectCountryScreen);
              } else if (state is AuthFailure) {
                setState(() {
                  isLoading = false;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Signup failed: ${state.error}")));
              }
            },
            child: BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                return Center(
                  child: Stack(
                    children: [
                      SingleChildScrollView(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                AppStrings.hello,
                                style: TextStyle(
                                  fontSize: 50,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                AppStrings.signupToGetStarted,
                                style: TextStyle(
                                  fontSize: 24,
                                  color: AppColors.textColor,
                                ),
                              ),
                              const SizedBox(height: 30),
                              Row(
                                children: [
                                  const Text(
                                    AppStrings.emailId,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.textColor,
                                    ),
                                  ),
                                  Text(
                                    "*",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.errorColor,
                                    ),
                                  ),
                                ],
                              ),
                              CustomTextField(
                                  controller: _emailidController,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return AppStrings.emailEmpty;
                                    } else if (!RegExp(emailPattern)
                                        .hasMatch(value)) {
                                      return AppStrings.invalidEmail;
                                    }
                                    return null;
                                  }),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  const Text(
                                    "Password",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.textColor,
                                    ),
                                  ),
                                  Text(
                                    "*",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.errorColor,
                                    ),
                                  ),
                                ],
                              ),
                              CustomTextField(
                                controller: _passwordController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Password cannot be empty";
                                  } else if (!RegExp(passwordPattern)
                                      .hasMatch(value)) {
                                    return "Password must have 8 characters, 1 uppercase, 1 special character, and 1 number";
                                  }
                                  return null;
                                },
                                obscureText: !_isPasswordVisible,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _isPasswordVisible
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _isPasswordVisible = !_isPasswordVisible;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  const Text(
                                    "Confirm Password",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.textColor,
                                    ),
                                  ),
                                  Text(
                                    "*",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.errorColor,
                                    ),
                                  ),
                                ],
                              ),
                              CustomTextField(
                                controller: _confirmPasswordController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Password cannot be empty";
                                  } else if (value !=
                                      _passwordController.text) {
                                    return "Passwords do not match";
                                  }
                                  return null;
                                },
                                obscureText: !_isConfirmPasswordVisible,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _isConfirmPasswordVisible
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _isConfirmPasswordVisible =
                                          !_isConfirmPasswordVisible;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(height: 20),
                              CustomButton(
                                text: "Sign Up",
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    setState(() {
                                      isLoading = true;
                                    });
                                    debugPrint("Signup button pressed");
                                    BlocProvider.of<AuthBloc>(context)
                                        .add(SignupButtonPressed(
                                      email: _emailidController.text.trim(),
                                      password: _passwordController.text.trim(),
                                    ));
                                  }
                                },
                              ),
                              const SizedBox(height: 20),
                              const Center(
                                child: Text(
                                  AppStrings.continueWith,
                                  style: TextStyle(color: AppColors.textColor),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Facebook login coming soon...'),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.lightGrey,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 30,
                                        vertical: 12,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          "assets/facebook.png",
                                          height: 24,
                                        ),
                                        const SizedBox(width: 10),
                                        const Text(
                                          AppStrings.facebook,
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: AppColors.textColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      context
                                          .read<AuthBloc>()
                                          .add(GoogleSignInRequested());
                                    },
                                    style: ElevatedButton.styleFrom(
                                      fixedSize: Size(172, 48),
                                      backgroundColor: AppColors.lightGrey,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 30,
                                        vertical: 12,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          "assets/google.png",
                                          height: 24,
                                        ),
                                        const SizedBox(width: 10),
                                        const Text(
                                          AppStrings.google,
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: AppColors.textColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(AppStrings.alreadyHaveAccount),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.pushReplacementNamed(
                                          context, RoutesName.loginScreen);
                                    },
                                    child: Text(
                                      AppStrings.login,
                                      style: TextStyle(
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (isLoading)
                        Positioned.fill(
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
