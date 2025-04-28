import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/export.dart';

class NotificationPage extends StatefulWidget {
  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<NotificationBloc>().add(FetchNotifications());
    });
  }

  String formatDate(String? dateString) {
    if (dateString == null) return AppStrings.unknownDate;
    final date = DateTime.parse(dateString).toLocal();
    final now = DateTime.now();

    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return AppStrings.today;
    } else if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day - 1) {
      return AppStrings.yesterday;
    } else {
      return "${date.day}/${date.month}/${date.year}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: Padding(
          padding: const EdgeInsets.only(left: 28.0),
          child: IconButton(
              icon: Icon(Icons.arrow_back, color: AppColors.textColor),
              onPressed: () {
                Navigator.pop(context);
              }),
        ),
        centerTitle: true,
        title: Text(
          AppStrings.notification,
          style: TextStyle(
            color: AppColors.textColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == "mark_all_read") {
                print("Mark all as read clicked");
              } else if (value == "clear_all") {
                print("Clear all clicked");
                context.read<NotificationBloc>().add(ClearAllNotifications());
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                  value: "mark_all_read", child: Text(AppStrings.markAllRead)),
              PopupMenuItem(value: "clear_all", child: Text(AppStrings.clearAll)),
            ],
            icon: Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: Icon(Icons.more_vert, color: AppColors.textColor),
            ),
          ),
        ],
      ),
      body: BlocBuilder<NotificationBloc, NotificationState>(
        builder: (context, state) {
          if (state is NotificationLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is NotificationLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
              physics: AlwaysScrollableScrollPhysics(),
              itemCount: state.notifications.length,
              itemBuilder: (context, index) {
                final notification = state.notifications[index];
                final date = formatDate(notification.publishedAt);
                bool isNewDate = index == 0 ||
                    formatDate(state.notifications[index - 1].publishedAt) !=
                        date;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isNewDate)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 0, 8),
                        child: Text(
                          date,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.subTextColor,
                          ),
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                      child: Card(
                        elevation: 2,
                        color: AppColors.backgroundColor,
                        child: ListTile(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              RoutesName.newsScreen,
                              arguments: notification,
                            );
                          },
                          leading: CircleAvatar(
                            radius: 24,
                            backgroundColor: AppColors.backgroundColor,
                            child: ClipOval(
                              child: (notification.urlToImage != null &&
                                      notification.urlToImage.isNotEmpty)
                                  ? CachedNetworkImage(
                                      imageUrl: notification.urlToImage,
                                      fit: BoxFit.cover,
                                      width: 48,
                                      height: 48,
                                      placeholder: (context, url) =>
                                          CircularProgressIndicator(),
                                      errorWidget: (context, url, error) =>
                                          Icon(Icons.article, size: 24),
                                    )
                                  : Icon(Icons.article, size: 24),
                            ),
                          ),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  notification.source != null &&
                                          notification.source.name != null
                                      ? notification.source.name
                                      : AppStrings.unknownSource,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuButton(
                                onSelected: (value) {
                                  if (value == "delete") {
                                    context
                                        .read<NotificationBloc>()
                                        .add(DeleteNotification(index));
                                  }
                                },
                                itemBuilder: (context) => [
                                  PopupMenuItem(
                                    value: "delete",
                                    child: Text(AppStrings.delete),
                                  ),
                                ],
                                icon: Icon(Icons.more_vert),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          } else if (state is NotificationError) {
            return Center(child: Text('${AppStrings.error}: ${state.message}'));
          }
          return Center(child: Text(AppStrings.noNotifications));
        },
      ),
    );
  }
}
