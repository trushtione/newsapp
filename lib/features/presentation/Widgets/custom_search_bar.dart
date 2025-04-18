import 'package:news_app/export.dart';

class CustomSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onChanged;

  CustomSearchBar({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: 'Search',
          suffixIcon: Icon(Icons.search, color: AppColors.textColor),
          enabledBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: AppColors.lightGrey),
            borderRadius: BorderRadius.circular(6),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: AppColors.darkGrey, width: 1), 
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
