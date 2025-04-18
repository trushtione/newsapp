import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_event.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_state.dart';

class ChooseTopicsScreen extends StatefulWidget {
  @override
  _ChooseTopicsScreenState createState() => _ChooseTopicsScreenState();
}

class _ChooseTopicsScreenState extends State<ChooseTopicsScreen> {
  TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChooseTopicsBloc()..add(LoadSavedTopics()),
      child: BlocBuilder<ChooseTopicsBloc, ChooseTopicsState>(
        builder: (context, state) {
          return GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            behavior: HitTestBehavior.translucent,
            child: Scaffold(
              backgroundColor: AppColors.backgroundColor,
              appBar: AppBar(
                backgroundColor: AppColors.backgroundColor,
                leading: Padding(
                  padding: const EdgeInsets.only(left: 26.0),
                  child: IconButton(
                    icon: Icon(Icons.arrow_back),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                title: Text(
                  'Choose your Topics',
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                centerTitle: true,
              ),
              body: SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
                      child: CustomSearchBar(
                        controller: searchController,
                        onChanged: (query) {
                          context
                              .read<ChooseTopicsBloc>()
                              .add(SearchTopics(query));
                        },
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
                        child: SingleChildScrollView(
                          child: Wrap(
                            spacing: 8.0,
                            runSpacing: 8.0,
                            children: state.filteredTopics.map((topic) {
                              final isSelected =
                                  state.selectedTopics.contains(topic);
                              return GestureDetector(
                                onTap: () {
                                  context
                                      .read<ChooseTopicsBloc>()
                                      .add(SelectTopic(topic));
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 12.0, horizontal: 24.0),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppColors.primaryColor
                                        : AppColors.backgroundColor,
                                    borderRadius: BorderRadius.circular(6.0),
                                    border: Border.all(
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                  child: Text(
                                    topic,
                                    style: TextStyle(
                                      color: isSelected
                                          ? AppColors.backgroundColor
                                          : AppColors.primaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(32, 0, 32, 8),
                      child: CustomButton(
                        text: "Next",
                        onPressed: () {
                          print('Selected topic: ${state.selectedTopics}');
                          Navigator.pushNamed(
                              context, RoutesName.newsSourceScreen);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
