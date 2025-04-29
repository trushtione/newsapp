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
    {'name': 'Daily Mail', 'icon': 'assets/daily_mail.png', 'isFollowing': false},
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
    final followStates = await _getFollowStates();
    _allNewsSources = _defaultSources.map((source) {
      final followState = followStates.firstWhere(
        (state) => state['name'] == source['name'],
        orElse: () => {'name': source['name'], 'isFollowing': false},
      );
      return {...source, 'isFollowing': followState['isFollowing']};
    }).toList();

    emit(NewsSourceLoaded(newsSources: List.from(_allNewsSources)));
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
    final index =
        _allNewsSources.indexWhere((s) => s['name'] == event.sourceName);
    if (index != -1) {
      _allNewsSources[index] = {
        ..._allNewsSources[index],
        'isFollowing': !_allNewsSources[index]['isFollowing']
      };

      await _setFollowState(
        event.sourceName,
        _allNewsSources[index]['isFollowing'],
      );

      if (_currentQuery.isNotEmpty) {
        add(FilterNewsSources(_currentQuery));
      } else {
        emit(NewsSourceLoaded(newsSources: List.from(_allNewsSources)));
      }
    }
  }


  Future<List<Map<String, dynamic>>> _getFollowStates() async {
    try {
      final snapshot = await _firestore.collection('news_sources').get();
      return snapshot.docs.isEmpty
          ? []
          : snapshot.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      return [];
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