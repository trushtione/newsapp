import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'news_source_event.dart';
part 'news_source_state.dart';

class NewsSourceBloc extends Bloc<NewsSourceEvent, NewsSourceState> {
  final List<Map<String, dynamic>> _newsSources = [
    {'name': 'CNBC', 'icon': 'assets/cnbc.png', 'isFollowing': false},
    {'name': 'VICE', 'icon': 'assets/vice.png', 'isFollowing': false},
    {'name': 'Vox', 'icon': 'assets/vox.png', 'isFollowing': false},
    {'name': 'BBC News', 'icon': 'assets/bbc.png', 'isFollowing': false},
    {'name': 'SCMP', 'icon': 'assets/scmp.png', 'isFollowing': false},
    {'name': 'CNN', 'icon': 'assets/cnn.png', 'isFollowing': false},
    {'name': 'MSN', 'icon': 'assets/msn.png', 'isFollowing': false},
    {'name': 'CNET', 'icon': 'assets/cnet.png', 'isFollowing': false},
    {'name': 'USA Today', 'icon': 'assets/usa_today.png', 'isFollowing': false},
    {'name': 'TIME', 'icon': 'assets/time.png', 'isFollowing': false},
    {'name': 'Buzzfeed', 'icon': 'assets/buzzfeed.png', 'isFollowing': false},
    {'name': 'Daily Mail', 'icon': 'assets/daily_mail.png', 'isFollowing': false},
  ];

  NewsSourceBloc() : super(NewsSourceLoaded(newsSources: [])) {
    on<LoadNewsSources>((event, emit) {
      emit(NewsSourceLoaded(newsSources: List.from(_newsSources)));
    });

    on<FilterNewsSources>((event, emit) {
      final filteredList = _newsSources
          .where((source) =>
              source['name'].toLowerCase().contains(event.query.toLowerCase()))
          .toList();
      emit(NewsSourceLoaded(newsSources: filteredList));
    });

    on<ToggleFollow>((event, emit) {
      final updatedList = List<Map<String, dynamic>>.from(state.newsSources);
      final index = updatedList.indexWhere((s) => s['name'] == event.sourceName);
      if (index != -1) {
        updatedList[index] = {
          ...updatedList[index],
          'isFollowing': !updatedList[index]['isFollowing']
        };
        emit(NewsSourceLoaded(newsSources: updatedList));
      }
    });
  }
}
