import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/create_news/create_news_state.dart';
import 'package:news_app/features/presentation/blocs/create_news/create_news_bloc.dart';
import 'package:news_app/features/presentation/blocs/create_news/create_news_event.dart';

class CreateNewsPage extends StatefulWidget {
  const CreateNewsPage({Key? key}) : super(key: key);

  @override
  State<CreateNewsPage> createState() => _CreateNewsPageState();
}

class _CreateNewsPageState extends State<CreateNewsPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  String? _coverPhotoPath;

  @override
  void initState() {
    super.initState();
    _titleController.addListener(_onTextChanged);
    _contentController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    context.read<CreateNewsBloc>().add(UpdateFormFields(
          title: _titleController.text,
          content: _contentController.text,
          coverPhotoPath: _coverPhotoPath,
        ));
  }

  Future<void> _pickCoverPhoto(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _coverPhotoPath = pickedFile.path;
      });
      context.read<CreateNewsBloc>().add(UpdateFormFields(
            title: _titleController.text,
            content: _contentController.text,
            coverPhotoPath: _coverPhotoPath,
          ));
    }
  }

  Future<void> _showImageSourceDialog() async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Image Source'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _pickCoverPhoto(ImageSource.gallery);
              },
              child: const Text('Gallery'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _pickCoverPhoto(ImageSource.camera);
              },
              child: const Text('Camera'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateNewsBloc, CreateNewsState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          appBar: AppBar(
            backgroundColor: AppColors.backgroundColor,
            title: const Text('Create News'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {},
              ),
            ],
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: _showImageSourceDialog,
                child: Container(
                  height: 180,
                  width: double.infinity,
                  margin: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.lightGrey),
                    borderRadius: BorderRadius.circular(6.0),
                    color: AppColors.lightGrey,
                    image: state.coverPhotoPath != null
                        ? DecorationImage(
                            image: FileImage(File(state.coverPhotoPath!)),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: state.coverPhotoPath == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.add, color: AppColors.lightGrey, size: 30),
                            SizedBox(height: 8),
                            Text('+ Add Cover Photo',
                                style: TextStyle(color: AppColors.lightGrey)),
                          ],
                        )
                      : null,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    hintText: 'News title',
                    hintStyle: TextStyle(color: AppColors.subTextColor),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const Divider(color: AppColors.lightGrey),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextField(
                    controller: _contentController,
                    maxLines: null,
                    decoration: const InputDecoration(
                      hintText: 'Add News/Article',
                      hintStyle: TextStyle(color: AppColors.subTextColor),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.lightGrey)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Image.asset('assets/fonts.png'),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Image.asset('assets/alignment.png'),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Image.asset('assets/image.png'),
                      onPressed: _showImageSourceDialog,
                    ),
                    IconButton(
                      icon: Image.asset('assets/threedots.png'),
                      onPressed: () {},
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: state.isPublishButtonEnabled
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AuthorProfilePage(),
                            ),
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: state.isPublishButtonEnabled
                        ? AppColors.primaryColor
                        : AppColors.lightGrey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Publish',
                      style: TextStyle(fontSize: 16, color: AppColors.backgroundColor)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
