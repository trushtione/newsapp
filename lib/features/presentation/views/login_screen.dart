import 'package:news_app/export.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailidController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final storage = FlutterSecureStorage();
  bool isPasswordVisible = false;
  bool isRememberMeChecked = false;
  bool isLoading = false;
  final String passwordPattern =
      r'^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$';
  final String emailPattern =
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';

  @override
  void initState() {
    super.initState();
    _loadSavedCredentials();
  }

  Future<void> _loadSavedCredentials() async {
    final savedEmail = await storage.read(key: 'email');
    final savedPassword = await storage.read(key: 'password');
    final remember = await storage.read(key: 'rememberMe');

    if (savedEmail != null && savedPassword != null && remember == 'true') {
      setState(() {
        _emailidController.text = savedEmail;
        _passwordController.text = savedPassword;
        isRememberMeChecked = true;
      });

      context.read<AuthBloc>().add(
            LoginSubmitted(
              email: savedEmail,
              password: savedPassword,
            ),
          );
    }
  }

  Future<void> _saveCredentials(String email, String password) async {
    await storage.write(key: 'email', value: email);
    await storage.write(key: 'password', value: password);
    await storage.write(
        key: 'rememberMe', value: isRememberMeChecked.toString());
  }

  Future<void> _clearCredentials() async {
    await storage.delete(key: 'email');
    await storage.delete(key: 'password');
    await storage.delete(key: 'rememberMe');
  }

  @override
  void dispose() {
    _emailidController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(),
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) async {
            if (state is AuthLoading) {
              setState(() {
                isLoading = true;
              });
            } else {
              setState(() {
                isLoading = false;
              });
            }
            if (state is AuthSuccess || state is AuthGoogleSuccess) {
              setState(() {
                isLoading = false;
              });
              if (isRememberMeChecked) {
                await _saveCredentials(
                  _emailidController.text.trim(),
                  _passwordController.text.trim(),
                );
              } else {
                await _clearCredentials();
              }
              Navigator.pushReplacementNamed(context, RoutesName.homepage);
            } else if (state is AuthFailure) {
              setState(() {
                isLoading = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error)),
              );
            } else if (state is AuthLoading) {
              setState(() {
                isLoading = true;
              });
            }
          },
          child: Stack(
            children: [
              LayoutBuilder(
                builder: (context, constraints) => Container(
                  padding: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 8.0),
                  alignment: Alignment.center,
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 40),
                          const Text(
                            "Hello",
                            style: TextStyle(
                              fontSize: 50,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            "Again!",
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Welcome back you’ve",
                            style: TextStyle(
                                fontSize: 16, color: AppColors.textColor),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "been missed",
                            style: TextStyle(
                                fontSize: 16, color: AppColors.textColor),
                          ),
                          const SizedBox(height: 30),
                          Row(
                            children: [
                              const Text(
                                "EmailId",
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
                          const SizedBox(height: 5),
                          CustomTextField(
                            controller: _emailidController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Username cannot be empty";
                              } else if (!RegExp(emailPattern)
                                  .hasMatch(value)) {
                                return "Invalid email address";
                              }
                              return null;
                            },
                          ),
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
                            obscureText: !isPasswordVisible,
                            suffixIcon: IconButton(
                              icon: Icon(
                                isPasswordVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                setState(() {
                                  isPasswordVisible = !isPasswordVisible;
                                });
                              },
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Checkbox(
                                    value: isRememberMeChecked,
                                    onChanged: (value) {
                                      setState(() {
                                        isRememberMeChecked = value!;
                                      });
                                    },
                                    activeColor: AppColors.primaryColor,
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: VisualDensity(
                                        horizontal: -4, vertical: -4),
                                  ),
                                  Text("Remember me"),
                                ],
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pushNamed(
                                      context, RoutesName.forgotPasswordScreen);
                                },
                                style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero),
                                child: Text(
                                  "Forgot the password?",
                                  style:
                                      TextStyle(color: AppColors.primaryColor),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          CustomButton(
                            text: 'Login',
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                context.read<AuthBloc>().add(
                                      LoginSubmitted(
                                        email: _emailidController.text.trim(),
                                        password:
                                            _passwordController.text.trim(),
                                      ),
                                    );
                              }
                            },
                          ),
                          const SizedBox(height: 20),
                          const Center(child: Text("or continue with")),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('Facebook login coming soon...'),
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
                                    Image.asset("assets/facebook.png",
                                        height: 24),
                                    const SizedBox(width: 10),
                                    const Text("Facebook",
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: AppColors.textColor)),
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
                                    Image.asset("assets/google.png",
                                        height: 24),
                                    const SizedBox(width: 10),
                                    const Text("Google",
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: AppColors.textColor)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text("don’t have an account? "),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacementNamed(
                                        context, RoutesName.signupScreen);
                                  },
                                  child: const Text(
                                    "Sign Up",
                                    style: TextStyle(
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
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
        ),
      ),
    );
  }
}
