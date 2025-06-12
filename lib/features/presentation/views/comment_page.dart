import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/widgets/loading_indicator.dart';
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

  void _activateReplyBox(String name) {
    setState(() {
      _isReplying = true;
      _replyingTo = name;
    });
    FocusScope.of(context).requestFocus(FocusNode());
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
            padding: const EdgeInsets.only(left: 12.0),
            child: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          centerTitle: true,
          title: const Text(AppStrings.comments),
        ),
        body: AppPagePadding(
          child: Column(
            children: [
              Expanded(
                child: BlocBuilder<CommentsBloc, CommentsState>(
                  builder: (context, state) {
                    if (state is CommentsLoading) {
                      return const Center(child: AppLoadingIndicator());
                    }
                    if (state is CommentsLoaded) {
                      return AppPagePadding(
                        child: ListView.builder(
                          itemCount: state.comments.length,
                          itemBuilder: (context, index) {
                            final comment = state.comments[index];
                            return CommentTile(
                              comment: comment,
                              onReplyTap: () => _activateReplyBox(comment['name']),
                            );
                          },
                        ),
                      );
                    }
                    if (state is CommentsError) {
                      return Center(child: Text(state.error));
                    }
                    return const Center(child: Text(AppStrings.noComments));
                  },
                ),
              ),
              const Divider(),
              SafeArea(
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _commentController,
                        decoration: InputDecoration(
                          hintText: _isReplying
                              ? "${AppStrings.replyTo} $_replyingTo..."
                              : AppStrings.typeComment,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: Image.asset(AppAssetStrings.sendIcon),
                      onPressed: () {
                        if (_commentController.text.isNotEmpty) {
                          context.read<CommentsBloc>().add(
                                AddComment(_commentController.text,
                                    replyingTo:
                                        _isReplying ? _replyingTo : null),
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
        ),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage:
                  AssetImage(comment['image'] ?? AppAssetStrings.defaultImage),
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
        Text(comment['comment']),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(Icons.favorite,
                size: 16, color: AppColors.pinkColor),
            const SizedBox(width: 4),
            Text("${comment['likes']}",
                style: TextStyle(color: AppColors.lightGrey)),
            const SizedBox(width: 16),
            TextButton(
              onPressed: onReplyTap,
              child: Text(AppStrings.reply,
                  style: const TextStyle(color: AppColors.primaryColor)),
            ),
          ],
        ),
        if (comment['replyingTo'] != null && comment['replyingTo'].isNotEmpty)
          Text(
            "Replying to ${comment['replyingTo']}",
            style: const TextStyle(color: Colors.blueGrey),
          ),
        const Divider(),
      ],
    );
  }
}
