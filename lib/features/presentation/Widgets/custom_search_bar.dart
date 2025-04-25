import 'package:news_app/export.dart';

class CustomSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onChanged;

  const CustomSearchBar({
    Key? key,
    required this.controller,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: TextField(
          controller: controller,
          onChanged: onChanged,
          style: TextStyle(fontSize: 14, color: AppColors.textColor),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 0),
          hintText: 'Search',
          hintStyle: TextStyle(color: AppColors.lightGrey, fontSize: 14),
          suffixIcon: Icon(Icons.search, color: AppColors.textColor, size: 20),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.lightGrey, width: 1),
            borderRadius: BorderRadius.circular(6),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.darkGrey, width: 1),
            borderRadius: BorderRadius.circular(6),
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.lightGrey, width: 1),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }
}