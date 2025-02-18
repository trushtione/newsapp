import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/Widgets/custom_text_field.dart';

class reset_password_screen extends StatefulWidget {
  @override
  _ResetPasswordPageState createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<reset_password_screen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;

  final String passwordPattern =
      r'^(?=.*[A-Z])(?=.*[!@#$%^&*(),.?":{}|<>])(?=.*\d)[A-Za-z\d!@#$%^&*(),.?":{}|<>]{8,}$';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(""),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Reset",
                        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                      const Text(
                        "Password",
                        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          const Text(
                            "New Password",
                            style: TextStyle(fontSize: 16,),
                          ),
                          Text(
                            "*",
                            style: TextStyle(fontSize: 16,color: Colors.red),
                          ),
                        ],
                      ),
                      CustomTextField(controller: _passwordController, obscureText: !_passwordVisible, validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password cannot be empty";
                        } else if (!RegExp(passwordPattern).hasMatch(value)) {
                          return "Password must have 8 characters, 1 uppercase, 1 special character, and 1 number";
                        }
                        return null;
                      },
                      suffixIcon: IconButton(
                        icon: Icon(
                          _passwordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            _passwordVisible = !_passwordVisible;
                          });
                        },
                      ),
                      ),
                      // const SizedBox(height: 8),
                      // TextFormField(
                      //   controller: _passwordController,
                      //   obscureText: !_passwordVisible,
                      //   decoration: InputDecoration(
                      //     suffixIcon: IconButton(
                      //       icon: Icon(
                      //         _passwordVisible
                      //             ? Icons.visibility
                      //             : Icons.visibility_off,
                      //       ),
                      //       onPressed: () {
                      //         setState(() {
                      //           _passwordVisible = !_passwordVisible;
                      //         });
                      //       },
                      //     ),
                      //     border: const OutlineInputBorder(),
                      //   ),
                      //   validator: (value) {
                      //     if (value == null || value.isEmpty) {
                      //       return "Password cannot be empty";
                      //     } else if (!RegExp(passwordPattern).hasMatch(value)) {
                      //       return "Password must have 8 characters, 1 uppercase, 1 special character, and 1 number";
                      //     }
                      //     return null;
                      //   },
                      // ),
                      // const SizedBox(height: 16),
                      Row(
                        children: [
                          const Text(
                            "Confirm New Password",
                            style: TextStyle(fontSize: 16,),
                          ),
                          Text(
                            "*",
                            style: TextStyle(fontSize: 16,color: Colors.red),
                          ),
                        ],
                      ),
                      // const SizedBox(height: 8),
                      // TextFormField(
                      //   controller: _confirmPasswordController,
                      //   obscureText: !_confirmPasswordVisible,
                      //   decoration: InputDecoration(
                      //     suffixIcon: IconButton(
                      //       icon: Icon(
                      //         _confirmPasswordVisible
                      //             ? Icons.visibility
                      //             : Icons.visibility_off,
                      //       ),
                      //       onPressed: () {
                      //         setState(() {
                      //           _confirmPasswordVisible = !_confirmPasswordVisible;
                      //         });
                      //       },
                      //     ),
                      //     border: const OutlineInputBorder(),
                      //   ),
                      //   validator: (value) {
                      //     if (value == null || value.isEmpty) {
                      //       return "Confirm password cannot be empty";
                      //     } else if (value != _passwordController.text) {
                      //       return "Passwords do not match";
                      //     }
                      //     return null;
                      //   },
                      // ),
                      CustomTextField(controller: _confirmPasswordController, validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Confirm password cannot be empty";
                        } else if (value != _passwordController.text) {
                          return "Passwords do not match";
                        }
                        return null;
                      },
                      obscureText: !_confirmPasswordVisible,
                       suffixIcon: IconButton(
                        icon: Icon(
                          _confirmPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            _confirmPasswordVisible = !_confirmPasswordVisible;
                          });
                        },
                      ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            CustomButton(text: "Submit", onPressed: (){
              if (_formKey.currentState!.validate()) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => congratulations_screen(),
                  ),
                );
              }
            })
            // SizedBox(
            //   width: double.infinity,
            //   child: ElevatedButton(
            //     onPressed: () {
            //       if (_formKey.currentState!.validate()) {
            //         Navigator.push(
            //           context,
            //           MaterialPageRoute(
            //             builder: (context) => congratulations_screen(),
            //           ),
            //         );
            //       }
            //     },
            //     style: ElevatedButton.styleFrom(
            //       minimumSize: const Size(double.infinity, 50),
            //       backgroundColor: Color(0xFF1877F2),
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(10),
            //       ),
            //     ),
            //     child: const Text(
            //       "Submit",
            //       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
