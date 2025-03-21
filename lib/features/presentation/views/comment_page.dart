import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/comment/comments_bloc.dart';
import 'package:news_app/features/presentation/blocs/comment/comments_event.dart';
import 'package:news_app/features/presentation/blocs/comment/comments_state.dart';

class CommentsPage extends StatefulWidget {
  @override
  _CommentsPageState createState() => _CommentsPageState();
}

class _CommentsPageState extends State<CommentsPage> {
  final TextEditingController _commentController = TextEditingController();
  bool _isReplying = false;
  String _replyingTo = "";

  @override
  void initState() {
    super.initState();
    context.read<CommentsBloc>().add(LoadComments());
  }

  // final List<Map<String, dynamic>> comments = [
  //   {
  //     'name': 'Wilson Franci',
  //     'comment':
  //         'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
  //     'likes': 125,
  //     'replies': 2,
  //     'image': 'assets/c1.png',
  //   },
  //   {
  //     'name': 'Marley Botosh',
  //     'comment':
  //         'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
  //     'likes': 12,
  //     'replies': 2,
  //     'image': 'assets/c2.png',
  //   },
  //   {
  //     'name': 'Alfonso Septimus',
  //     'comment':
  //         'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
  //     'likes': 14000,
  //     'replies': 58,
  //     'image': 'assets/c3.png',
  //   },
  //   {
  //     'name': 'Omar Herwitz',
  //     'comment':
  //         'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
  //     'likes': 16,
  //     'replies': 0,
  //     'image': 'assets/c4.png',
  //   },
  // ];

  void _activateReplyBox(String name) {
    setState(() {
      _isReplying = true;
      _replyingTo = name;
    });
    FocusScope.of(context).requestFocus(FocusNode());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text("Comments"),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<CommentsBloc, CommentsState>(
              builder: (context, state) {
                if (state is CommentsLoaded) {
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: state.comments.length,
                    itemBuilder: (context, index) {
                      final comment = state.comments[index];
                      return CommentTile(
                        comment: comment,
                        onReplyTap: () => _activateReplyBox(comment['name']),
                      );
                    },
                  );
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
          const Divider(),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: _isReplying
                          ? "Replying to $_replyingTo..."
                          : "Type your comment",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ),
               const SizedBox(width: 8),
                IconButton(
                  icon: Image.asset('assets/send_icon.png'),
                  onPressed: () {
                    if (_commentController.text.isNotEmpty) {
                      context.read<CommentsBloc>().add(
                            AddComment(_commentController.text, replyingTo: _isReplying ? _replyingTo : null),
                          );
                    }
                    setState(() {
                      _isReplying = false;
                      _replyingTo = "";
                      _commentController.clear();
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CommentTile extends StatelessWidget {
  final Map<String, dynamic> comment;
  final VoidCallback onReplyTap;

  const CommentTile(
      {super.key, required this.comment, required this.onReplyTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(comment['image']),
              ),
              const SizedBox(width: 12),
              Text(
                comment['name'],
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 40.0),
            child: Text(comment['comment']),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 40.0),
            child: Row(
              children: [
                const Icon(Icons.favorite, size: 16, color: AppColors.pinkColor),
                const SizedBox(width: 4),
                Text("${comment['likes']}",
                    style: TextStyle(color: AppColors.lightGrey)),
                const SizedBox(width: 16),
                TextButton(
                  onPressed: onReplyTap,
                  child:
                      const Text("Reply", style: TextStyle(color: AppColors.primaryColor)),
                ),
              ],
            ),
          ),
          if (comment['replies'] > 0)
            Padding(
              padding: const EdgeInsets.only(left: 40.0, top: 4.0),
              child: Text(
                "See more (${comment['replies']})",
                style: const TextStyle(color: AppColors.primaryColor),
              ),
            ),
          const Divider(),
        ],
      ),
    );
  }
}
