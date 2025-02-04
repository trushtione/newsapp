import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:news_app/features/presentation/views/authorprofile1_page.dart';
import 'package:news_app/features/presentation/views/authprofile_page.dart';

class CreateNews_page extends StatefulWidget {
  const CreateNews_page({Key? key}) : super(key: key);

  @override
  State<CreateNews_page> createState() => _CreateNewsPageState();
}

class _CreateNewsPageState extends State<CreateNews_page> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  String? _coverPhotoPath;

  Future<void> _pickCoverPhoto(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _coverPhotoPath = pickedFile.path;
      });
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

  bool _isPublishButtonEnabled() {
    return _titleController.text.isNotEmpty &&
        _contentController.text.isNotEmpty &&
        _coverPhotoPath != null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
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
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(6.0),
                color: Colors.grey[200],
                image: _coverPhotoPath != null
                    ? DecorationImage(
                        image: FileImage(File(_coverPhotoPath!)),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: _coverPhotoPath == null
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.add, color: Colors.grey, size: 30),
                        SizedBox(height: 8),
                        Text('+ Add Cover Photo',
                            style: TextStyle(color: Colors.grey)),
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
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
              ),
            ),
          ),
          const Divider(color: Colors.grey),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                controller: _contentController,
                maxLines: null,
                decoration: const InputDecoration(
                  hintText: 'Add News/Article',
                  hintStyle: TextStyle(color: Colors.grey),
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
          border: Border(top: BorderSide(color: Colors.grey.shade300)),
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
              onPressed: _isPublishButtonEnabled() ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => author_profile_page(),
                  ),
                );
              } : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isPublishButtonEnabled() 
                    ? const Color(0xFF1877F2)
                    : Colors.grey,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Publish',
                  style: TextStyle(fontSize: 16, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
