import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/export.dart';

class ResetPasswordScreen extends StatefulWidget {
  @override
  _ResetPasswordPageState createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;

  final String passwordPattern =
      r'^(?=.*[A-Z])(?=.*[!@#$%^&*(),.?":{}|<>])(?=.*\d)[A-Za-z\d!@#$%^&*(),.?":{}|<>]{8,}$';

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: AppColors.backgroundColor,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SafeArea(
          child: AppPagePadding(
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
                            AppStrings.reset,
                            style: TextStyle(
                                fontSize: 30, fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            AppStrings.password,
                            style: TextStyle(
                                fontSize: 30, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Text(
                                AppStrings.newPassword,
                                style: TextStyle(fontSize: 16),
                              ),
                              Text(
                                "*",
                                style: TextStyle(fontSize: 16, color: AppColors.errorColor),
                              ),
                            ],
                          ),
                          CustomTextField(
                            controller: _passwordController,
                            obscureText: !_passwordVisible,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.passwordEmpty;
                              } else if (!RegExp(passwordPattern).hasMatch(value)) {
                                return AppStrings.passwordInvalid;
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
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Text(
                                AppStrings.confirmNewPassword,
                                style: TextStyle(fontSize: 16),
                              ),
                              Text(
                                "*",
                                style: TextStyle(fontSize: 16, color: AppColors.errorColor),
                              ),
                            ],
                          ),
                          CustomTextField(
                            controller: _confirmPasswordController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.confirmPasswordEmpty;
                              } else if (value != _passwordController.text) {
                                return AppStrings.passwordsDoNotMatch;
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
                CustomButton(
                    text: AppStrings.submit,
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pushReplacementNamed(context, RoutesName.congratulationsScreen);
                      }
                    })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
