import 'package:news_app/export.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  
  final String? Function(String?)? validator;
  final bool obscureText;
  final Widget? suffixIcon;

  const CustomTextField({
    Key? key,
    required this.controller,
    this.validator,
    this.obscureText = false,
    this.suffixIcon,  
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelStyle: TextStyle(color: AppColors.textColor),
        hintStyle: TextStyle(color: AppColors.subTextColor),
        suffixIcon: suffixIcon,
        border: const OutlineInputBorder(),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primaryColor, width: 1.5),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(
              color: AppColors.errorColor, width: 1.5),
        ),
        filled: true,
        fillColor: AppColors.backgroundColor,
      ),
      validator: validator, 
    );
  }
}
