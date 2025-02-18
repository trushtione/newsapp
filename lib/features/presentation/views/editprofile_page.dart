
import 'package:news_app/export.dart';
class Editprofile_Page extends StatefulWidget {
  const Editprofile_Page({Key? key}) : super(key: key);

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<Editprofile_Page> {
  final _formKey = GlobalKey<FormState>();
  File? _profileImage;
  final TextEditingController _usernameController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  final String emailPattern = r'^[^@]+@[^@]+\.[^@]+$';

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
      MaterialPageRoute(builder: (context) => author_profile_page()),
    );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text(
          'Edit Profile',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check, color: Colors.black),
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
                        backgroundColor: Colors.grey[200],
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
                                          leading: const Icon(Icons.photo_album),
                                          title: const Text('Choose from Gallery'),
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
                              color: Color(0xFF1877F2),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              color: Colors.white,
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
                  CustomTextField(controller: _usernameController, validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Username cannot be empty";
                    } else if (!RegExp(emailPattern).hasMatch(value)) {
                      return "Invalid email address";
                    }
                    return null;
                  }),
                // const SizedBox(height: 20),
                // TextFormField(
                //   decoration: InputDecoration(
                //     labelText: 'Username',
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //   ),
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Username cannot be empty';
                //     }
                //     return null;
                //   },
                // ),
                // const SizedBox(height: 20),
                // TextFormField(
                //   decoration: InputDecoration(
                //     labelText: 'Full Name',
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //   ),
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Full Name cannot be empty';
                //     }
                //     return null;
                //   },
                // ),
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
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                  CustomTextField(controller: _usernameController,validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Full Name cannot be empty';
                }
                return null;
              },),
              Row(
                children: [
                  const Text(
                    "Email Address",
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
              CustomTextField(controller: _usernameController,validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Email Address cannot be empty';
                }
                if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                  return 'Please enter a valid email address';
                }
                return null;
              },),
                // const SizedBox(height: 20),
                // TextFormField(
                //   decoration: InputDecoration(
                //     labelText: 'Email Address*',
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //   ),
                //   keyboardType: TextInputType.emailAddress,
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Email Address cannot be empty';
                //     }
                //     if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                //       return 'Please enter a valid email address';
                //     }
                //     return null;
                //   },
                // ),
                // const SizedBox(height: 20),
                // TextFormField(
                //   decoration: InputDecoration(
                //     labelText: 'Phone Number*',
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //   ),
                //   keyboardType: TextInputType.phone,
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Phone Number cannot be empty';
                //     }
                //     if (!RegExp(r'^\d{10}$').hasMatch(value)) {
                //       return 'Phone Number must be exactly 10 digits';
                //     }
                //     return null;
                //   },
                // ),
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
                      color: const Color.fromARGB(255, 243, 7, 7),
                    ),
                  ),
                ],
              ),
              CustomTextField(controller: _usernameController,validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Phone Number cannot be empty';
                }
                if (!RegExp(r'^\d{10}$').hasMatch(value)) {
                  return 'Phone Number must be exactly 10 digits';
                }
                return null;
              },),
              Row(
                children: [
                  const Text(
                    "Bio",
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
              CustomTextField(controller: _usernameController,validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bio cannot be empty';
                }
                return null;
              },),
              Row(
                children: [
                  const Text(
                    "Website",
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
              CustomTextField(controller: _usernameController,validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Website cannot be empty';
                }
                return null;
              },),
                // const SizedBox(height: 20),
                // TextFormField(
                //   decoration: InputDecoration(
                //     labelText: 'Bio',
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //   ),
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Bio cannot be empty';
                //     }
                //     return null;
                //   },
                // ),
                // const SizedBox(height: 20),
                // TextFormField(
                //   decoration: InputDecoration(
                //     labelText: 'Website',
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //   ),
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Website cannot be empty';
                //     }
                //     return null;
                //   },
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
