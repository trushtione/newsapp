import 'package:news_app/export.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepositoryImpl notificationRepository;

  NotificationBloc({required this.notificationRepository}) : super(NotificationLoading()) {
    on<FetchNotifications>(_fetchNotifications);
    on<DeleteNotification>(_deleteNotification);
    on<ClearAllNotifications>(_clearAllNotifications);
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
    void _clearAllNotifications(
      ClearAllNotifications event, Emitter<NotificationState> emit) {
    emit(NotificationLoaded([]));
  }
  }

  