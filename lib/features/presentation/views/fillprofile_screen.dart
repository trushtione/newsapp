import 'package:news_app/export.dart';

class fillprofile_screen extends StatefulWidget {
  const fillprofile_screen({Key? key}) : super(key: key);

  @override
  _FillProfileScreenState createState() => _FillProfileScreenState();
}

class _FillProfileScreenState extends State<fillprofile_screen> {
  final _formKey = GlobalKey<FormState>();
  File? _profileImage;
  final TextEditingController _usernameController = TextEditingController();

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path); 
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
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
              const SizedBox(height: 20),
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
                      color: const Color.fromARGB(255, 243, 7, 7),
                    ),
                  ),
                ],
              ),
              CustomTextField(controller: _usernameController,validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Username cannot be empty';
                }
                return null;
              },
              ),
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
                      color: const Color.fromARGB(255, 243, 7, 7),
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
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomButton(
          text: 'Next',
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Home_page()),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please fix the errors')),
              );
            }
          },
        ),
      ),

      // bottomNavigationBar: Padding(
      //   padding: const EdgeInsets.all(16.0),
      //   child: SizedBox(
      //     width: double.infinity,
      //     child: ElevatedButton(
      //       onPressed: () {
      //         if (_formKey.currentState!.validate()) {
      //           Navigator.push(
      //             context,
      //             MaterialPageRoute(builder: (context) => Home_page()), 
      //           );
      //         } else {
      //           ScaffoldMessenger.of(context).showSnackBar(
      //             const SnackBar(content: Text('Please fix the errors')),
      //           );
      //         }
      //       },
      //       style: ElevatedButton.styleFrom(
      //         backgroundColor: Color(0xFF1877F2),
      //         padding: const EdgeInsets.symmetric(vertical: 16),
      //         shape: RoundedRectangleBorder(
      //           borderRadius: BorderRadius.circular(8),
      //         ),
      //       ),
      //       child: const Text(
      //         'Next',
      //         style: TextStyle(fontSize: 16, color: Colors.white),
      //       ),
      //     ),
      //   ),
      // ),
    );
  }
}
