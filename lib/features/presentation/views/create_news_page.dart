import 'package:dotted_border/dotted_border.dart';
import 'package:news_app/export.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
class CreateNewsPage extends StatefulWidget {
  const CreateNewsPage({Key? key}) : super(key: key);

  @override
  State<CreateNewsPage> createState() => _CreateNewsPageState();
}

class _CreateNewsPageState extends State<CreateNewsPage> {
  late quill.QuillController _titleQuillController;
  late quill.QuillController _quillController;
  late FocusNode _titleFocusNode;
  late FocusNode _contentFocusNode;
  bool _showToolbar = false;
  bool _showAlignmentToolbar = false;

  String? _coverPhotoPath;

  @override
  void initState() {
    super.initState();
    _titleFocusNode = FocusNode();
    _contentFocusNode = FocusNode();
    _titleQuillController = quill.QuillController.basic();
    _quillController = quill.QuillController.basic();
    _titleQuillController.addListener(_onTextChanged);
    _quillController.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _titleFocusNode.dispose();
    _contentFocusNode.dispose();
    _quillController.dispose();
    _titleQuillController.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    context.read<CreateNewsBloc>().add(UpdateFormFields(
          title: _titleQuillController.document.toPlainText().trim(),
          content: _quillController.document.toPlainText().trim(),
          coverPhotoPath: _coverPhotoPath,
        ));
  }

  void _showDiscardConfirmation() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(AppStrings.discardPost),
        content: const Text(AppStrings.discardPostDes),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text(AppStrings.discard),
          ),
        ],
      ),
    );
  }

  Future<void> _pickCoverPhoto(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _coverPhotoPath = pickedFile.path;
      });
      context.read<CreateNewsBloc>().add(UpdateFormFields(
            title: _titleQuillController.document.toPlainText().trim(),
            content: _quillController.document.toPlainText(),
            coverPhotoPath: _coverPhotoPath,
          ));
    }
  }

  Future<void> _showImageSourceBottomSheet() async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(6)),
      ),
      builder: (context) {
        return Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text(AppStrings.gallery),
              onTap: () {
                Navigator.pop(context);
                _pickCoverPhoto(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text(AppStrings.camera),
              onTap: () {
                Navigator.pop(context);
                _pickCoverPhoto(ImageSource.camera);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _uploadNewsToSupabase({
    required String title,
    required String content,
    required String? localImagePath,
  }) async {
    try {
      String? imageUrl;

      if (localImagePath != null) {
        final file = File(localImagePath);
        final fileExtension = file.path.split('.').last;
        final fileName = 'cover_${const Uuid().v4()}.$fileExtension';

        final storageResponse = await Supabase.instance.client.storage
            .from('news-covers')
            .upload(fileName, file);

        imageUrl = Supabase.instance.client.storage
            .from('news-covers')
            .getPublicUrl(fileName);
      }

      final response = await Supabase.instance.client.from('news').insert({
        'title': title,
        'content': content,
        'image_url': imageUrl,
        'created_at': DateTime.now().toIso8601String(),
      });

      debugPrint('News created successfully: $response');

      Navigator.pushReplacementNamed(context, RoutesName.homepage);
    } catch (e) {
      debugPrint('Error uploading news: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to publish news')),
      );
    }
  }

  void _toggleAlignmentToolbar() {
    setState(() {
      _showAlignmentToolbar = !_showAlignmentToolbar;
    });
  }

  void _showFontFamilyPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Select Font',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildFontTile(
                        'Default',
                        'Lorem ipsum dolor sit amet',
                        const TextStyle(fontSize: 16),
                      ),
                      _buildFontTile(
                        'Roboto',
                        'Lorem ipsum dolor sit amet',
                        TextStyle(fontFamily: 'Roboto', fontSize: 16),
                      ),
                      _buildFontTile(
                        'Lato',
                        'Lorem ipsum dolor sit amet',
                        TextStyle(fontFamily: 'Lato', fontSize: 16),
                      ),
                      _buildFontTile(
                        'Poppins',
                        'Lorem ipsum dolor sit amet',
                        TextStyle(fontFamily: 'Poppins', fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFontTile(String fontName, String sampleText, TextStyle style) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      title: Text(sampleText, style: style),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(fontName, style: const TextStyle(color: Colors.grey)),
      ),
      onTap: () {
        _quillController.formatSelection(
          quill.Attribute.fromKeyValue('font', fontName == 'Default' ? null : fontName),
        );
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateNewsBloc, CreateNewsState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          behavior: HitTestBehavior.translucent,
          child: Scaffold(
            backgroundColor: AppColors.backgroundColor,
            appBar: AppBar(
              backgroundColor: AppColors.backgroundColor,
              title: const Text(AppStrings.createNews),
              leading: Padding(
                padding: const EdgeInsets.only(left: 12.0),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              actions: [
                PopupMenuButton<String>(
                  icon: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Icon(Icons.more_vert),
                  ),
                  onSelected: (value) {
                    if (value == 'discard') {
                      _showDiscardConfirmation();
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: 'discard',
                      child: Text('Discard Post'),
                    ),
                  ],
                ),
              ],
            ),
            body: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: _showImageSourceBottomSheet,
                    child: AppPagePadding(
                      child: state.coverPhotoPath == null
                          ? DottedBorder(
                              borderType: BorderType.RRect,
                              radius: const Radius.circular(6),
                              dashPattern: const [6, 4],
                              color: AppColors.lightGrey,
                              strokeWidth: 1.5,
                              child: Container(
                                height: 180,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.lightGrey.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(6.0),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.add,
                                        color: AppColors.lightGrey, size: 30),
                                    SizedBox(height: 8),
                                    Text('Add Cover Photo',
                                        style: TextStyle(
                                            color: AppColors.textColor)),
                                  ],
                                ),
                              ),
                            )
                          : Stack(
                              children: [
                                Container(
                                  height: 180,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6.0),
                                    image: DecorationImage(
                                      image: FileImage(
                                          File(state.coverPhotoPath!)),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 8,
                                  right: 8,
                                  child: InkWell(
                                    onTap: _showImageSourceBottomSheet,
                                    child: Container(
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.black54,
                                      ),
                                      padding: const EdgeInsets.all(6),
                                      child: const Icon(
                                        Icons.edit,
                                        size: 20,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            Container(
                              constraints: const BoxConstraints(minHeight: 20, maxHeight: 100),
                              child: quill.QuillEditor(
                                controller: _titleQuillController,
                                scrollController: ScrollController(),
                                focusNode: _titleFocusNode,
                              ),
                            ),
                            if (_titleQuillController.document.isEmpty() ||
                                _titleQuillController.document.toPlainText().trim().isEmpty)
                              Positioned.fill(
                                child: GestureDetector(
                                  onTap: () {
                                    FocusScope.of(context).requestFocus(_titleFocusNode);
                                  },
                                  child: Container(
                                    alignment: Alignment.centerLeft,
                                    padding: const EdgeInsets.symmetric(horizontal: 4),
                                    color: Colors.transparent,
                                    child: const Text(
                                      'News Title',
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 1),
                        const Divider(color: AppColors.lightGrey),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: quill.QuillEditor(
                              controller: _quillController,
                              scrollController: ScrollController(),
                              focusNode: _contentFocusNode,
                            ),
                          ),
                          if (_quillController.document.isEmpty() ||
                              _quillController.document.toPlainText().trim().isEmpty)
                            Positioned(
                              left: 0,
                              top: -2,
                              child: GestureDetector(
                                onTap: () {
                                  FocusScope.of(context).requestFocus(_contentFocusNode);
                                },
                                child: Container(
                                  color: Colors.transparent,
                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
                                  alignment: Alignment.centerLeft,
                                  child: const Text(
                                    'Add News/Article',
                                    style: TextStyle(
                                      color: AppColors.subTextColor,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Visibility(
                    visible: _showToolbar,
                    child: AppPagePadding(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          width: 300,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.textColor.withOpacity(0.1),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconButton(
                                icon: const Text('B',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                                onPressed: () {
                                  _titleQuillController
                                      .formatSelection(quill.Attribute.bold);
                                  _quillController
                                      .formatSelection(quill.Attribute.bold);
                                },
                              ),
                              IconButton(
                                icon: const Text('I',
                                    style:
                                        TextStyle(fontStyle: FontStyle.italic)),
                                onPressed: () {
                                  _titleQuillController
                                      .formatSelection(quill.Attribute.italic);
                                  _quillController
                                      .formatSelection(quill.Attribute.italic);
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.format_list_bulleted),
                                onPressed: () => _quillController
                                    .formatSelection(quill.Attribute.ul),
                              ),
                              IconButton(
                                icon: const Icon(Icons.format_list_numbered),
                                onPressed: () => _quillController
                                    .formatSelection(quill.Attribute.ol),
                              ),
                              IconButton(
                                icon: const Icon(Icons.link),
                                onPressed: () async {
                                  String? url;
                                  url = await showDialog<String>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text('Add Link'),
                                      content: TextField(
                                        autofocus: true,
                                        decoration: const InputDecoration(
                                            hintText: 'Enter URL'),
                                        onChanged: (value) => url = value,
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, url),
                                          child: const Text('Add'),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (url != null) {
                                    _quillController.formatSelection(
                                        quill.LinkAttribute(url));
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: SafeArea(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  AppPagePadding(
                    child: Container(
                      decoration: const BoxDecoration(
                        border:
                            Border(top: BorderSide(color: AppColors.lightGrey)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                icon: Image.asset('assets/fonts.png'),
                                onPressed: _showFontFamilyPicker,
                              ),
                              IconButton(
                                  icon: Image.asset('assets/alignment.png'),
                                  onPressed: () {
                                    if (!_showAlignmentToolbar) {
                                      setState(() {
                                        _showAlignmentToolbar = true;
                                        _showToolbar = false;
                                      });
                                    } else {
                                      setState(() {
                                        _showAlignmentToolbar = false;
                                      });
                                    }
                                  }),
                              IconButton(
                                icon: Image.asset('assets/image.png'),
                                onPressed: _showImageSourceBottomSheet,
                              ),
                              IconButton(
                                icon: Image.asset('assets/threedots.png'),
                                onPressed: () {
                                 if (!_showToolbar) {
                                    setState(() {
                                      _showToolbar = true;
                                      _showAlignmentToolbar = false;
                                    });
                                  } else {
                                    setState(() {
                                      _showToolbar = false;
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                          ElevatedButton(
                            onPressed: state.isPublishButtonEnabled
                                ? () async {
                                    await _uploadNewsToSupabase(
                                      title: _titleQuillController.document
                                          .toPlainText()
                                          .trim(),
                                      content: _quillController.document
                                          .toPlainText(),
                                      localImagePath: _coverPhotoPath,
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
                            child: const Text(AppStrings.publish,
                                style: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.backgroundColor)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_showAlignmentToolbar)
                    Positioned(
                      bottom: kBottomNavigationBarHeight + 10,
                      left: 100,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.format_align_left,
                                  color: AppColors.textColor),
                              onPressed: () {
                                _quillController.formatSelection(
                                    quill.Attribute.leftAlignment);
                                setState(() => _showAlignmentToolbar = false);
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.format_align_center,
                                  color: AppColors.textColor),
                              onPressed: () {
                                _quillController.formatSelection(
                                    quill.Attribute.centerAlignment);
                                setState(() => _showAlignmentToolbar = false);
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.format_align_right,
                                  color: AppColors.textColor),
                              onPressed: () {
                                _quillController.formatSelection(
                                    quill.Attribute.rightAlignment);
                                setState(() => _showAlignmentToolbar = false);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
