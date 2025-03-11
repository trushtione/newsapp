import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/country/country_bloc.dart';
import 'package:news_app/features/presentation/blocs/country/country_event.dart';
import 'package:news_app/features/presentation/blocs/signup/signup_event.dart';
import 'package:news_app/features/presentation/blocs/signup/signup_bloc.dart';
import 'package:news_app/features/presentation/blocs/signup/signup_state.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignupScreen> {
  final String emailPattern = r'^[^@]+@[^@]+\.[^@]+$';
  final String passwordPattern =
      r'^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$';

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: BlocProvider(
        create: (context) => SignupBloc(auth: FirebaseAuth.instance),
        child: BlocListener<SignupBloc, SignupState>(
          listener: (context, state) {
            if (state is SignupSuccess) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BlocProvider(
                    create: (context) => CountryBloc()..add(FetchCountries()),
                    child: SelectCountryScreen(),
                  ),
                ),
              );
            } else if (state is SignupFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Signup failed: ${state.error}")));
            }
          },
          child: BlocBuilder<SignupBloc, SignupState>(
            builder: (context, state) {
              return Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Hello!",
                          style: TextStyle(
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Signup to get Started",
                          style: TextStyle(
                            fontSize: 24,
                            color: AppColors.textColor,
                          ),
                        ),
                        const SizedBox(height: 30),
                        Row(
                          children: [
                            const Text(
                              "Username",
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
                            controller: _usernameController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Username cannot be empty";
                              } else if (!RegExp(emailPattern)
                                  .hasMatch(value)) {
                                return "Invalid email address";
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
                            } else if (value != _passwordController.text) {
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
                              debugPrint("Signup button pressed");
                              BlocProvider.of<SignupBloc>(context)
                                  .add(SignupButtonPressed(
                                email: _usernameController.text.trim(),
                                password: _passwordController.text.trim(),
                              ));
                            }
                          },
                        ),
                        const SizedBox(height: 20),
                        const Center(
                          child: Text(
                            "or continue with",
                            style: TextStyle(color: AppColors.textColor),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton(
                              onPressed: () {},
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
                                  Image.network(
                                    "https://img.icons8.com/color/48/facebook-new.png",
                                    height: 24,
                                  ),
                                  const SizedBox(width: 10),
                                  const Text(
                                    "Facebook",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.textColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {},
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
                                  Image.network(
                                    "https://img.icons8.com/color/48/google-logo.png",
                                    height: 24,
                                  ),
                                  const SizedBox(width: 10),
                                  const Text(
                                    "Google",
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
                            const Text("Already have an account? "),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const LoginScreen()));
                              },
                              child: const Text(
                                "Login",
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
              );
            },
          ),
        ),
      ),
    );
  }
}
