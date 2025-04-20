import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:news_app/config/routes/routes_name.dart';
import 'package:news_app/features/domain/entities/colors.dart';
import 'package:news_app/features/presentation/Widgets/custom_button.dart';
import 'package:news_app/features/presentation/Widgets/custom_text_field.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FillProfileScreen extends StatefulWidget {
  const FillProfileScreen({Key? key}) : super(key: key);

  @override
  _FillProfileScreenState createState() => _FillProfileScreenState();
}

class _FillProfileScreenState extends State<FillProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _websiteController = TextEditingController();
  File? _imageFile;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  void _loadUserProfile() async {
    firebase_auth.User? user = firebase_auth.FirebaseAuth.instance.currentUser;
    if (user == null) {
      print('User not authenticated');
      Navigator.pushReplacementNamed(context, RoutesName.loginScreen);
      return;
    }

    try {
      DocumentSnapshot userData = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      if (!userData.exists) {
        print('Creating new user profile');
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'username': '',
          'fullName': '',
          'email': user.email ?? '',
          'phone': '',
          'profileImage': '',
          'bio': '',
          'website': '',
        });
        return;
      }

      final data = userData.data() as Map<String, dynamic>;

      setState(() {
        _usernameController.text = data['username']?.toString().trim() ?? '';
        _fullNameController.text = data['fullName']?.toString().trim() ?? '';
        _emailController.text = data['email']?.toString().trim() ?? '';
        _phoneController.text = data['phone']?.toString().trim() ?? '';
        _bioController.text = data['bio']?.toString().trim() ?? '';
        _websiteController.text = data['website']?.toString().trim() ?? '';

        if (data['profileImage'] != null &&
            data['profileImage'].toString().isNotEmpty) {
          _imageFile = File(data['profileImage']);
        }
      });
    } catch (e) {
      print('Error loading profile: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error loading profile')),
      );
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await ImagePicker().pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  Future<String?> _uploadImage(File imageFile) async {
    try {
      firebase_auth.User? user =
          firebase_auth.FirebaseAuth.instance.currentUser;
      if (user == null) return null;

      final supabase = Supabase.instance.client;
      String filePath = 'profile-images/${user.uid}.jpg';
      final bytes = imageFile.readAsBytesSync();
      final response = await supabase.storage
          .from('profile-images')
          .uploadBinary(filePath, bytes,
              fileOptions:
                  const FileOptions(cacheControl: '3600', upsert: true));

      if (response.isNotEmpty) {
        return supabase.storage.from('profile-images').getPublicUrl(filePath);
      } else {
        throw Exception("Upload failed: Empty response");
      }
    } catch (e) {
      print("Image upload failed: $e");
      return null;
    }
  }

  void _submitProfile() async {
    if (_formKey.currentState!.validate()) {
      firebase_auth.User? user =
          firebase_auth.FirebaseAuth.instance.currentUser;
      if (user != null) {
        String? imageUrl;
        if (_imageFile != null) {
          imageUrl = await _uploadImage(_imageFile!);
        }

        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'username': _usernameController.text.trim(),
          'fullName': _fullNameController.text.trim(),
          'email': _emailController.text.trim(),
          'phone': _phoneController.text.trim(),
          'profileImage': imageUrl ?? '',
          'bio': _bioController.text.trim(),
          'website': _websiteController.text.trim(),
        }, SetOptions(merge: true));

        Navigator.pushReplacementNamed(context, RoutesName.homepage);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: AppColors.backgroundColor,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.textColor),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          title: const Text('Fill your Profile',
              style: TextStyle(
                color: AppColors.textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              )),
          centerTitle: true,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundImage: _imageFile != null
                                ? FileImage(_imageFile!)
                                : AssetImage('assets/Profile.png')
                                    as ImageProvider,
                            backgroundColor: AppColors.lightGrey,
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (context) => BottomSheet(
                                    onClosing: () {},
                                    builder: (context) {
                                      return Padding(
                                        padding: const EdgeInsets.all(24.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            ListTile(
                                              leading:
                                                  const Icon(Icons.camera_alt),
                                              title: const Text('Take a Photo'),
                                              onTap: () {
                                                _pickImage(ImageSource.camera);
                                                Navigator.pop(context);
                                              },
                                            ),
                                            ListTile(
                                              leading: const Icon(
                                                  Icons.photo_album),
                                              title: const Text(
                                                  'Choose from Gallery'),
                                              onTap: () {
                                                _pickImage(
                                                    ImageSource.gallery);
                                                Navigator.pop(context);
                                              },
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: const BoxDecoration(
                                  color: AppColors.primaryColor,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  color: AppColors.backgroundColor,
                                  size: 18,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildTextField("Username", _usernameController,
                        validator: _validateUsername),
                    _buildTextField("Full Name", _fullNameController,
                        validator: _validateFullName),
                    _buildTextField("Email Address", _emailController,
                        validator: _validateEmail),
                    _buildTextField("Phone Number", _phoneController,
                        validator: _validatePhoneNumber,
                        keyboardType: TextInputType.phone),
                    _buildTextField("Bio", _bioController,
                        validator: _validateBio),
                    _buildTextField("Website", _websiteController,
                        validator: _validateWebsite),
                  ],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
            child: CustomButton(
              text: 'Next',
              onPressed: _submitProfile,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool isRequired = true,
      String? Function(String?)? validator,
      TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label,
                style: TextStyle(fontSize: 16, color: AppColors.textColor)),
            if (isRequired) ...[
              const SizedBox(width: 4),
              Text('*', style: TextStyle(color: Colors.red, fontSize: 16)),
            ]
          ],
        ),
        CustomTextField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  String? _validateUsername(String? value) {
    if (value == null || value.trim().isEmpty) return "Username cannot be empty";
    if (value.length < 3) return "Username must be at least 3 characters";
    return null;
  }

  String? _validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) return "Full Name cannot be empty";
    if (!RegExp(r"^[a-zA-Z\s]+$").hasMatch(value)) return "Only letters and spaces allowed";
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return "Email cannot be empty";
    value = value.trim();
    if (!RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$").hasMatch(value)) return "Enter a valid email";
    return null;
  }

  String? _validatePhoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) return "Phone Number cannot be empty";
    if (!RegExp(r"^\d{10}$").hasMatch(value)) return "Enter a valid 10-digit phone number";
    return null;
  }

  String? _validateBio(String? value) {
    if (value == null || value.trim().isEmpty) return "Bio cannot be empty";
    return null;
  }

  String? _validateWebsite(String? value) {
    if (value == null || value.trim().isEmpty) return "Website cannot be empty";
    return null;
  }
}
