import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/Widgets/custom_text_field.dart';

class Login_Screen extends StatefulWidget {
  const Login_Screen({super.key});

  @override
  State<Login_Screen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<Login_Screen> {
  final Auth _auth = Auth();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;
  bool isRememberMeChecked = false;
  final String passwordPattern = r'^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$';
  final String emailPattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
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
                      color: Color(0xFF1877F2),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Welcome back you’ve",
                    style: TextStyle(
                        fontSize: 16,
                        color: Color.fromARGB(255, 7, 1, 1)),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "been missed",
                    style: TextStyle(
                        fontSize: 16,
                        color: Color.fromARGB(255, 7, 1, 1)),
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
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  CustomTextField(controller: _usernameController, validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Username cannot be empty";
                    } else if (!RegExp(emailPattern).hasMatch(value)) {
                      return "Invalid email address";
                    }
                    return null;
                  }),
                  // TextFormField(
                  //   controller: _usernameController,
                  //   decoration: InputDecoration(
                  //     labelStyle: const TextStyle(color: Colors.black),
                  //     hintText: "Input text",
                  //     hintStyle: const TextStyle(color: Colors.grey),
                  //     errorText: _usernameController.text.isEmpty
                  //         ? "Invalid Username"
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
                  //     suffixIcon: _usernameController.text.isEmpty
                  //         ? const Icon(Icons.close,
                  //             color: Color.fromARGB(255, 244, 54, 54))
                  //         : null,
                  //     filled: true,
                  //     fillColor:Colors.white,
                  //     // fillColor: _usernameController.text.isEmpty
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
                          color: Colors.red,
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
                  // const SizedBox(height: 5),
                  // TextFormField(
                  //   controller: _passwordController,
                  //   obscureText: !isPasswordVisible,
                  //   decoration: InputDecoration(
                  //     labelStyle: const TextStyle(color: Colors.black),
                  //     border: const OutlineInputBorder(),
                  //     focusedBorder: const OutlineInputBorder(
                  //       borderSide: BorderSide(color: Colors.blue, width: 1.5),
                  //     ),
                  //     suffixIcon: IconButton(
                  //       icon: Icon(
                  //         isPasswordVisible
                  //             ? Icons.visibility
                  //             : Icons.visibility_off,
                  //       ),
                  //       onPressed: () {
                  //         setState(() {
                  //           isPasswordVisible = !isPasswordVisible;
                  //         });
                  //       },
                  //     ),
                  //   ),
                  // ),
                  const SizedBox(height: 10),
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
                            activeColor:Color(0xFF1877F2),
                          ),
                          const Text("Remember me"),
                        ],
                      ),
                      TextButton( 
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => forgotpassword_screen(),
                            ),
                          );
                        },
                        child: const Text(
                          "Forgot the password?",
                          style: TextStyle(color: Color(0xFF1877F2)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  CustomButton(
                  text: 'Login', 
                  onPressed: ()
                  {
                    if (_formKey.currentState!.validate()) {
                      Home_page();
                    }
                  }),
                  // SizedBox(
                  //   width: double.infinity,
                  //   child: ElevatedButton(
                  //     onPressed: () {
                  //       // if (_formKey.currentState!.validate()) {
                  //         login_screen();
                  //       //   Navigator.push(context, MaterialPageRoute(builder: (context) => Home_page(),),);
                  //       // }
                  //     },
                  //     style: ElevatedButton.styleFrom(
                  //       backgroundColor: Color(0xFF1877F2),
                  //       padding: const EdgeInsets.symmetric(
                  //         horizontal: 30,
                  //         vertical: 12,
                  //       ),
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(8),
                  //       ),
                  //     ),
                  //     child: const Text(
                  //       "Login",
                  //       style: TextStyle(fontSize: 16, color: Colors.white),
                  //     ),
                  //   ),
                  // ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text("or continue with"),
                      ),
                    ],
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
                                color: Color.fromARGB(255, 5, 5, 5),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(172, 48),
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
                                color: Color.fromARGB(255, 5, 5, 5),
                              ),
                            ),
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
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const signup_screen(),
                              ),
                            );
                          },
                          child: const Text(
                            "Sign Up",
                            style: TextStyle(
                              color: Color(0xFF1877F2),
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
    );
  }
  void login_screen() async {
    String username = _usernameController.text;
    String password = _passwordController.text;

    UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: username,
      password: password,
    );
    User? user = userCredential.user;
    if (user != null) {
      print('User creation successful : ${userCredential.toString()}');
       Navigator.pushNamed(context, "/Home_page");
    } else {
      print('User creation failed');
    }
  }
}
