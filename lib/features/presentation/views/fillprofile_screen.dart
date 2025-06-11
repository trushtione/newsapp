import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:news_app/config/routes/routes_name.dart';
import 'package:news_app/core/app_strings/app_asset_strings.dart';
import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/features/domain/entities/colors.dart';
import 'package:news_app/features/presentation/Widgets/app_page_padding.dart';
import 'package:news_app/features/presentation/Widgets/custom_button.dart';
import 'package:news_app/features/presentation/Widgets/custom_text_field.dart';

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
          final imageUrl = data['profileImage'].toString();
          if (imageUrl.startsWith('http')) {
            _imageFile = null;
          } else if (File(imageUrl).existsSync()) {
            _imageFile = File(imageUrl);
          }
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
      final user = firebase_auth.FirebaseAuth.instance.currentUser;
      if (user == null) return null;

      final supabase = Supabase.instance.client;
      final fileName =
          '${user.uid}_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final filePath = 'profile-images/$fileName';

      print('Uploading image to Supabase: $filePath');

      await supabase.storage.from('profile-images').upload(filePath, imageFile,
          fileOptions: const FileOptions(cacheControl: '3600', upsert: true));

      final imageUrl =
          supabase.storage.from('profile-images').getPublicUrl(filePath);
      print('Generated Supabase public URL: $imageUrl');

      if (imageUrl.isNotEmpty) {
        try {
          await user.updatePhotoURL(imageUrl);
          await user.reload();
          print('Updated Firebase Auth photoURL successfully');

          await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .update({
            'profileImage': imageUrl,
            'updatedAt': FieldValue.serverTimestamp(),
          });
          print('Updated Firestore profile image successfully');

          return imageUrl;
        } catch (authError) {
          print('Error updating auth/firestore: $authError');
          return imageUrl;
        }
      }
      return null;
    } catch (e) {
      print("Image upload failed: $e");
      return null;
    }
  }

  void _submitProfile() async {
    if (_formKey.currentState!.validate()) {
      try {
        setState(() {});
        firebase_auth.User? user =
            firebase_auth.FirebaseAuth.instance.currentUser;
        if (user == null) return;

        String? imageUrl;

        if (_imageFile != null) {
          print('Uploading new profile image...');
          imageUrl = await _uploadImage(_imageFile!);

          if (imageUrl != null) {
            print('Profile image uploaded successfully: $imageUrl');
          } else {
            print('Failed to upload profile image');
          }
        } else {
          imageUrl = user.photoURL;
          print('Using existing profile image: $imageUrl');
        }

        print('Saving user data to Firestore...');
        final userData = {
          'username': _usernameController.text.trim(),
          'fullName': _fullNameController.text.trim(),
          'email': _emailController.text.trim(),
          'phone': _phoneController.text.trim(),
          'bio': _bioController.text.trim(),
          'website': _websiteController.text.trim(),
          'updatedAt': FieldValue.serverTimestamp(),
        };

        if (imageUrl != null && imageUrl.isNotEmpty) {
          userData['profileImage'] = imageUrl;
        }

        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .set(userData, SetOptions(merge: true));

        print('Profile update complete. Navigating to congratulations screen.');
        if (mounted) {
          Navigator.pushReplacementNamed(
              context, RoutesName.congratulationsScreen);
        }
      } catch (e) {
        print('Error in _submitProfile: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('Failed to update profile: ${e.toString()}')),
          );
        }
      } finally {
        if (mounted) {
          setState(() {});
        }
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
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textColor),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            AppStrings.fillYourProfile,
            style: const TextStyle(
              color: AppColors.textColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: AppPagePadding(
            child: SingleChildScrollView(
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
                            child: _imageFile != null
                                ? ClipOval(
                                    child: Image.file(
                                      _imageFile!,
                                      width: 100,
                                      height: 100,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : FutureBuilder<DocumentSnapshot>(
                                    future: FirebaseFirestore.instance
                                        .collection('users')
                                        .doc(firebase_auth.FirebaseAuth.instance
                                            .currentUser?.uid)
                                        .get(),
                                    builder: (context, snapshot) {
                                      if (snapshot.connectionState ==
                                          ConnectionState.waiting) {
                                        return Image.asset(
                                          AppAssetStrings.profileImage,
                                          width: 100,
                                          height: 100,
                                          fit: BoxFit.cover,
                                        );
                                      }

                                      if (snapshot.hasError) {
                                        return Image.asset(
                                          AppAssetStrings.profileImage,
                                          width: 100,
                                          height: 100,
                                          fit: BoxFit.cover,
                                        );
                                      }

                                      if (!snapshot.hasData ||
                                          !snapshot.data!.exists) {
                                        return Image.asset(
                                          AppAssetStrings.profileImage,
                                          width: 100,
                                          height: 100,
                                          fit: BoxFit.cover,
                                        );
                                      }

                                      final profileImage =
                                          snapshot.data!.get('profileImage');
                                      if (profileImage == null ||
                                          profileImage.toString().isEmpty) {
                                        return Image.asset(
                                          AppAssetStrings.profileImage,
                                          width: 100,
                                          height: 100,
                                          fit: BoxFit.cover,
                                        );
                                      }

                                      return ClipOval(
                                        child: Image.network(
                                          profileImage.toString(),
                                          width: 100,
                                          height: 100,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                            return Image.asset(
                                              AppAssetStrings.profileImage,
                                              width: 100,
                                              height: 100,
                                              fit: BoxFit.cover,
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  ),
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
                                      return Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ListTile(
                                            leading:
                                                const Icon(Icons.camera_alt),
                                            title: Text(AppStrings.takePhoto),
                                            onTap: () {
                                              _pickImage(ImageSource.camera);
                                              Navigator.pop(context);
                                            },
                                          ),
                                          ListTile(
                                            leading:
                                                const Icon(Icons.photo_album),
                                            title: Text(
                                                AppStrings.chooseFromGallery),
                                            onTap: () {
                                              _pickImage(ImageSource.gallery);
                                              Navigator.pop(context);
                                            },
                                          ),
                                        ],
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
                    _buildTextField(AppStrings.username, _usernameController,
                        validator: _validateUsername),
                    _buildTextField(AppStrings.fullName, _fullNameController,
                        validator: _validateFullName),
                    _buildTextField(AppStrings.emailAddress, _emailController,
                        validator: _validateEmail),
                    _buildTextField(AppStrings.phoneNumber, _phoneController,
                        validator: _validatePhoneNumber,
                        keyboardType: TextInputType.phone),
                    _buildTextField(AppStrings.bio, _bioController,
                        validator: _validateBio),
                    _buildTextField(AppStrings.website, _websiteController,
                        validator: _validateWebsite),
                  ],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: AppPagePadding(
            child: CustomButton(
              text: AppStrings.next,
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
    if (value == null || value.trim().isEmpty) return AppStrings.usernameEmpty;
    if (value.length < 3) return AppStrings.usernameTooShort;
    return null;
  }

  String? _validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) return AppStrings.fullNameEmpty;
    if (!RegExp(r"^[a-zA-Z\s]+$").hasMatch(value))
      return AppStrings.fullNameInvalid;
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return AppStrings.emailEmpty;
    value = value.trim();
    if (!RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$")
        .hasMatch(value)) return AppStrings.emailInvalid;
    return null;
  }

  String? _validatePhoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) return AppStrings.phoneEmpty;
    if (!RegExp(r"^\d{10}$").hasMatch(value)) return AppStrings.phoneInvalid;
    return null;
  }

  String? _validateBio(String? value) {
    if (value == null || value.trim().isEmpty) return AppStrings.bioEmpty;
    return null;
  }

  String? _validateWebsite(String? value) {
    if (value == null || value.trim().isEmpty) return AppStrings.websiteEmpty;

    final urlPattern = r'^(https?:\/\/)?'
        r'?((([a-z\d]([a-z\d-]*[a-z\d])*)\.)+[a-z]{2,}|'
        r'((\d{1,3}\.){3}\d{1,3}))'
        r'(\:\d+)?(\/[-a-z\d%_.~+]*)*'
        r'(\?[;&a-z\d%_.~+=-]*)?'
        r'(\#[-a-z\d_]*)?\s*$';

    final match = RegExp(urlPattern, caseSensitive: false).hasMatch(value);

    if (!match) {
      if (!value.contains('.')) {
        return AppStrings.websiteInvalid;
      }

      if (!value.startsWith('http://') && !value.startsWith('https://')) {
        final fixedUrl = 'https://$value';
        if (RegExp(urlPattern, caseSensitive: false).hasMatch(fixedUrl)) {
          return null;
        }
      }

      return AppStrings.websiteInvalid;
    }

    return null;
  }
}
