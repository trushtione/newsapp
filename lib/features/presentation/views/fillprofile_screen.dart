import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/profile/profile_bloc.dart';
import 'package:news_app/features/presentation/blocs/profile/profile_event.dart';
import 'package:news_app/features/presentation/blocs/profile/profile_state.dart';

class FillProfileScreen extends StatefulWidget {
  const FillProfileScreen({Key? key}) : super(key: key);

  @override
  _FillProfileScreenState createState() => _FillProfileScreenState();
}

class _FillProfileScreenState extends State<FillProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textColor),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            final profileBloc = BlocProvider.of<ProfileBloc>(context);

            return Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: state.profileImage == null
                              ? AssetImage('assets/Profile.png')
                              : FileImage(state.profileImage!) as ImageProvider,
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
                                            leading:
                                                const Icon(Icons.camera_alt),
                                            title: const Text('Take a Photo'),
                                            onTap: () {
                                              profileBloc.pickImage(
                                                  ImageSource.camera);
                                              Navigator.pop(context);
                                            },
                                          ),
                                          ListTile(
                                            leading:
                                                const Icon(Icons.photo_album),
                                            title: const Text(
                                                'Choose from Gallery'),
                                            onTap: () {
                                              profileBloc.pickImage(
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
                  SizedBox(height: 20),
                  buildTextField(context, "Username", state.username, (value) {
                    context.read<ProfileBloc>().add(UsernameChanged(value));
                  }),
                  buildTextField(context, "Full Name", state.fullName, (value) {
                    context.read<ProfileBloc>().add(FullNameChanged(value));
                  }),
                  buildTextField(context, "Email Address", state.email,
                      (value) {
                    context.read<ProfileBloc>().add(EmailChanged(value));
                  }),
                  buildTextField(context, "Phone Number", state.phone, (value) {
                    context.read<ProfileBloc>().add(PhoneChanged(value));
                  }),
                ],
              ),
            );
          },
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
                MaterialPageRoute(builder: (context) => Homepage()),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please fix the errors')),
              );
            }
          },
        ),
      ),
    );
  }

  Widget buildTextField(BuildContext context, String label, String value,
      Function(String) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: AppColors.textColor)),
        CustomTextField(
          controller: TextEditingController(text: value),
          validator: (val) => val!.isEmpty ? '$label cannot be empty' : null,
        ),
      ],
    );
  }
}
