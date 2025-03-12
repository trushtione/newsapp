import 'package:news_app/export.dart';
import 'package:news_app/features/data/repository/notification_repository_impl.dart';
import 'package:news_app/features/data/model/news_article_model.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepositoryImpl notificationRepository;

  NotificationBloc({required this.notificationRepository}) : super(NotificationLoading()) {
    on<FetchNotifications>(_fetchNotifications);
    on<DeleteNotification>(_deleteNotification);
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
    void _deleteNotification(
        DeleteNotification event, Emitter<NotificationState> emit) {
      if (state is NotificationLoaded) {
        final currentState = state as NotificationLoaded;
        final updatedNotifications = List.of(currentState.notifications)
          ..removeAt(event.index);
        emit(NotificationLoaded(updatedNotifications));
      }
    }
  }

  