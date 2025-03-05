import 'package:news_app/export.dart';

class EditprofilePage extends StatefulWidget {
  const EditprofilePage({Key? key}) : super(key: key);

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditprofilePage> {
  final _formKey = GlobalKey<FormState>();
  File? _profileImage;
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _websiteController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  final String emailPattern = r'^[^@]+@[^@]+\.[^@]+$';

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
  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile saved successfully')),
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AuthorProfilePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.textColor),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text(
          'Edit Profile',
          style: TextStyle(color: AppColors.textColor),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check, color: AppColors.textColor),
            onPressed: _saveProfile,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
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
                        backgroundImage: _profileImage == null
                            ? AssetImage('assets/Profile.png')
                            : FileImage(_profileImage!) as ImageProvider,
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
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        ListTile(
                                          leading: const Icon(Icons.camera_alt),
                                          title: const Text('Take a Photo'),
                                          onTap: () {
                                            _pickImage(ImageSource.camera);
                                            Navigator.pop(context);
                                          },
                                        ),
                                        ListTile(
                                          leading:
                                              const Icon(Icons.photo_album),
                                          title:
                                              const Text('Choose from Gallery'),
                                          onTap: () {
                                            _pickImage(ImageSource.gallery);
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
                      } else if (!RegExp(emailPattern).hasMatch(value)) {
                        return "Invalid email address";
                      }
                      return null;
                    }),
                Row(
                  children: [
                    const Text(
                      "Full Name",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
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
                  controller: _fullNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Full Name cannot be empty';
                    }
                    return null;
                  },
                ),
                Row(
                  children: [
                    const Text(
                      "Email Address",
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
                  controller: _emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email Address cannot be empty';
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                Row(
                  children: [
                    const Text(
                      "Phone Number",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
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
                  controller: _phoneController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Phone Number cannot be empty';
                    }
                    if (!RegExp(r'^\d{10}$').hasMatch(value)) {
                      return 'Phone Number must be exactly 10 digits';
                    }
                    return null;
                  },
                ),
                Row(
                  children: [
                    const Text(
                      "Bio",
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
                  controller: _bioController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Bio cannot be empty';
                    }
                    return null;
                  },
                ),
                Row(
                  children: [
                    const Text(
                      "Website",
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
                  controller: _websiteController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Website cannot be empty';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
