import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/Widgets/custom_text_field.dart';

class signup_screen extends StatefulWidget {
  const signup_screen({super.key});

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<signup_screen> {
  final String emailPattern = r'^[^@]+@[^@]+\.[^@]+$';
  final String passwordPattern = r'^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$';

  final Auth _auth = Auth();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? _passwordError;
  String? _confirmPasswordError;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isFormSubmitted = false;

  void _validateForm() {
    setState(() {
      _passwordError = _passwordController.text.isEmpty ? "Password can't be empty" : null;
      _confirmPasswordError = _confirmPasswordController.text != _passwordController.text
          ? "Passwords do not match"
          : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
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
                  color: Color(0xFF1877F2),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Signup to get Started",
                style: TextStyle(
                  fontSize: 24,
                  color: Color.fromARGB(172, 12, 11, 11),
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  const Text(
                    "Username",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "*",
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 243, 7, 7),
                    ),
                  ),
                ],
              ),
              CustomTextField(controller: _usernameController, validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Username cannot be empty";
                    } else if (!RegExp(emailPattern).hasMatch(value)) {
                      return "Invalid email address";
                    }
                    return null;
                  }),
              // const SizedBox(height: 8),
              // TextFormField(
              //   controller: _usernameController,
              //   decoration: InputDecoration(
              //     hintStyle: const TextStyle(color: Colors.grey),
              //     errorText:  _isFormSubmitted && _usernameController.text.isEmpty
              //         ? "Username can't be empty"
              //         : null,
              //     border: const OutlineInputBorder(),
              //     focusedBorder: const OutlineInputBorder(
              //       borderSide: BorderSide(color: Colors.blue, width: 1.5),
              //     ),
              //     errorBorder: const OutlineInputBorder(
              //       borderSide: BorderSide(
              //           color: Color.fromARGB(255, 244, 54, 54),
              //           width: 1.5),
              //     ),
              //     suffixIcon: _isFormSubmitted && _usernameController.text.isEmpty
              //         ? const Icon(Icons.close,
              //             color: Color.fromARGB(255, 244, 54, 54))
              //         : null,
              //     filled: true,
              //     fillColor:Colors.white,
              //     //  _isFormSubmitted && _usernameController.text.isEmpty
              //     //     ? Colors.red[50]
              //     //     : null,
              //   ),
              //   onChanged: (value) {
              //     setState(() {});
              //   },
              // ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Text(
                    "Password",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "*",
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 243, 7, 7),
                    ),
                  ),
                ],
              ),
              CustomTextField(controller: _passwordController, validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Password cannot be empty";
                    } else if (!RegExp(passwordPattern).hasMatch(value)) {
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
                  ),),
              // const SizedBox(height: 8),
              // TextFormField(
              //   controller: _passwordController,
              //   obscureText: !_isPasswordVisible,
              //   decoration: InputDecoration(
              //     hintStyle: const TextStyle(color: Colors.grey),
              //     errorText: _passwordError,
              //     border: const OutlineInputBorder(),
              //     focusedBorder: const OutlineInputBorder(
              //       borderSide: BorderSide(color: Colors.blue, width: 1.5),
              //     ),
              //     suffixIcon: GestureDetector(
              //       onTap: () {
              //         setState(() {
              //           _isPasswordVisible = !_isPasswordVisible;
              //         });
              //       },
              //       child: Icon(
              //         _isPasswordVisible
              //             ? Icons.visibility
              //             : Icons.visibility_off,
              //       ),
              //     ),
              //   ),
              //   onChanged: (_) => _validateForm(),
              // ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Text(
                    "Confirm Password",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "*",
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 243, 7, 7),
                    ),
                  ),
                ],
              ),
              CustomTextField(controller: _confirmPasswordController, validator: (value) {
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
                        _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                      });
                    },
                  ),),
              // const SizedBox(height: 8),
              // TextFormField(
              //   controller: _confirmPasswordController,
              //   obscureText: !_isConfirmPasswordVisible,
              //   decoration: InputDecoration(
              //     hintStyle: const TextStyle(color: Colors.grey),
              //     errorText: _confirmPasswordError,
              //     border: const OutlineInputBorder(),
              //     focusedBorder: const OutlineInputBorder(
              //       borderSide: BorderSide(color: Colors.blue, width: 1.5),
              //     ),
              //     suffixIcon: GestureDetector(
              //       onTap: () {
              //         setState(() {
              //           _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
              //         });
              //       },
              //       child: Icon(
              //         _isConfirmPasswordVisible
              //             ? Icons.visibility
              //             : Icons.visibility_off,
              //       ),
              //     ),
              //   ),
              //   onChanged: (_) => _validateForm(),
              // ),
              const SizedBox(height: 20),
              CustomButton(text: "Sign Up", onPressed: (){
                if (_formKey.currentState!.validate()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => select_country_screen()),
                  );
                }
              }),
              // const SizedBox(height: 30),
              // CustomButton(text: "Sign Up", onPressed: (){
              //   _isFormSubmitted = true;
              //   _validateForm();
              //   if (_usernameController.text.isNotEmpty &&
              //       _passwordController.text.isNotEmpty &&
              //       _confirmPasswordController.text.isNotEmpty &&
              //       _passwordController.text == _confirmPasswordController.text) {
              //     signup_screen();
              //     Navigator.push(context, MaterialPageRoute(builder: (context) =>  select_country_screen(),),);
              //   }
              // }),
              // SizedBox(
              //   width: double.infinity,
              //   child: ElevatedButton(
              //     onPressed: () {
              //       _isFormSubmitted = true;
              //       _validateForm();
              //       if (_usernameController.text.isNotEmpty &&
              //           _passwordController.text.isNotEmpty &&
              //           _confirmPasswordController.text.isNotEmpty &&
              //           _passwordController.text == _confirmPasswordController.text) {
              //         signup_screen();
              //         Navigator.push(context, MaterialPageRoute(builder: (context) =>  select_country_screen(),),);
              //       }
              //     },
              //     style: ElevatedButton.styleFrom(
              //       backgroundColor: Color(0xFF1877F2),
              //       padding: const EdgeInsets.symmetric(
              //         horizontal: 30,
              //         vertical: 17,
              //       ),
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(8),
              //       ),
              //     ),
              //     child: const Text(
              //       "Sign Up",
              //       style: TextStyle(fontSize: 16, color: Colors.white),
              //     ),
              //   ),
              // ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  "or continue with",
                  style: TextStyle(color: Color.fromARGB(255, 9, 8, 8)),
                ),
              ),
              const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0x667080),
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
                                color: Color.fromARGB(255, 5, 5, 5),),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          fixedSize:Size(172,48),
                          backgroundColor: Color(0x667080),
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
                                color: Color.fromARGB(255, 5, 5, 5),),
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
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const Login_Screen()));
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: Color(0xFF1877F2),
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
    ),
    );
  }
  void signup_screen() async {
    String username = _usernameController.text;
    String password = _passwordController.text;
    String confirmPassword = _confirmPasswordController.text;

    UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: username,
      password: password,
    );
    User? user = userCredential.user;
    if (user != null) {
      print('User created successfully');
      Navigator.pushNamed( context, "/select_country_screen");
    } else {
      print('User creation failed');
    }
  }
}