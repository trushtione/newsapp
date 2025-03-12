import 'package:news_app/export.dart';
import 'package:news_app/features/data/repository/notification_repository_impl.dart';
import 'package:news_app/features/data/model/news_article_model.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepositoryImpl notificationRepository;

  NotificationBloc({required this.notificationRepository}) : super(NotificationLoading()) {
    on<FetchNotifications>(_fetchNotifications);
  }

  Future<void> _fetchNotifications(
      FetchNotifications event, Emitter<NotificationState> emit) async {
    emit(NotificationLoading());
    try {
      final notifications = await notificationRepository.fetchNotifications();
      emit(NotificationLoaded(notifications));
    } catch (e) {
      emit(NotificationError("Error: $e"));
    }
  }
}