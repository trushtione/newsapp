import 'package:news_app/export.dart';

part 'news_source_event.dart';
part 'news_source_state.dart';

class NewsSourceBloc extends Bloc<NewsSourceEvent, NewsSourceState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<Map<String, dynamic>> _defaultSources = [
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
    {
      'name': 'Daily Mail',
      'icon': 'assets/daily_mail.png',
      'isFollowing': false
    },
  ];

  List<Map<String, dynamic>> _allNewsSources = [];
  String _currentQuery = '';

  NewsSourceBloc() : super(NewsSourceLoaded(newsSources: [])) {
    on<LoadNewsSources>(_onLoadNewsSources);
    on<FilterNewsSources>(_onFilterNewsSources);
    on<ToggleFollow>(_onToggleFollow);
  }

  Future<void> _onLoadNewsSources(
      LoadNewsSources event, Emitter<NewsSourceState> emit) async {
    try {
      print('Loading news sources...');

      _allNewsSources = _defaultSources
          .map((source) => {...source, 'isFollowing': false})
          .toList();

      print('Initialized ${_allNewsSources.length} sources as unfollowed');

      //

      /*
      final followStates = await _getFollowStates();
      if (followStates.isNotEmpty) {
        print('Found ${followStates.length} existing follow states');
        for (var state in followStates) {
          final index = _allNewsSources.indexWhere((s) => s['name'] == state['name']);
          if (index != -1) {
            _allNewsSources[index] = {
              ..._allNewsSources[index],
              'isFollowing': state['isFollowing'] ?? false,
            };
            print('Updated follow state for ${state['name']}: ${state['isFollowing']}');
          }
        }
      }
      */

      emit(NewsSourceLoaded(newsSources: List.from(_allNewsSources)));
      print('Emitted NewsSourceLoaded with ${_allNewsSources.length} sources');
    } catch (e) {
      print('Error in _onLoadNewsSources: $e');
      _allNewsSources = _defaultSources
          .map((source) => {...source, 'isFollowing': false})
          .toList();
      emit(NewsSourceLoaded(newsSources: List.from(_allNewsSources)));
    }
  }

  void _onFilterNewsSources(
      FilterNewsSources event, Emitter<NewsSourceState> emit) {
    _currentQuery = event.query;
    final query = event.query.toLowerCase();
    final filteredList = _allNewsSources
        .where((source) => source['name'].toLowerCase().contains(query))
        .toList();

    emit(NewsSourceLoaded(newsSources: filteredList));
  }

  Future<void> _onToggleFollow(
      ToggleFollow event, Emitter<NewsSourceState> emit) async {
    int? index;
    try {
      index = _allNewsSources.indexWhere((s) => s['name'] == event.sourceName);
      if (index == -1) return;

      final newFollowState = !_allNewsSources[index]['isFollowing'];

      final oldState = _allNewsSources[index]['isFollowing'];

      _allNewsSources[index] = {
        ..._allNewsSources[index],
        'isFollowing': newFollowState
      };

      try {
        await _setFollowState(event.sourceName, newFollowState);

        if (_currentQuery.isNotEmpty) {
          add(FilterNewsSources(_currentQuery));
        } else {
          emit(NewsSourceLoaded(newsSources: List.from(_allNewsSources)));
        }
      } catch (e) {
        print('Error updating follow state in Firestore: $e');
        _allNewsSources[index] = {
          ..._allNewsSources[index],
          'isFollowing': oldState
        };
        emit(NewsSourceLoaded(newsSources: List.from(_allNewsSources)));
      }
    } catch (e) {
      print('Error toggling follow state: $e');
      if (index != null && index != -1) {
        emit(NewsSourceLoaded(newsSources: List.from(_allNewsSources)));
      }
    }
  }

  Future<void> _setFollowState(String sourceName, bool isFollowing) async {
    try {
      await _firestore.collection('news_sources').doc(sourceName).set({
        'name': sourceName,
        'isFollowing': isFollowing,
      }, SetOptions(merge: true));
    } catch (e) {
      print('Error setting follow state: $e');
    }
  }
}
