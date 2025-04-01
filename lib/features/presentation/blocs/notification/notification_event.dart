import 'package:equatable/equatable.dart';

abstract class NotificationEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchNotifications extends NotificationEvent {}

class DeleteNotification extends NotificationEvent {
  final int index;

  DeleteNotification(this.index);

  @override
  List<Object> get props => [index];
}
class ClearAllNotifications extends NotificationEvent {}