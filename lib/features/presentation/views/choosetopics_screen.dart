import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_event.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_state.dart';
import 'package:news_app/core/app_strings/app_strings.dart';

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
                leading: IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                title: Text(
                  AppStrings.chooseYourTopics,
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                centerTitle: true,
              ),
              body: SafeArea(
                child: AppPagePadding(
                  child: Column(
                    children: [
                      CustomSearchBar(
                        controller: searchController,
                        onChanged: (query) {
                          context
                              .read<ChooseTopicsBloc>()
                              .add(SearchTopics(query));
                        },
                      ),
                      const SizedBox(height: 16),
                      Expanded(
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
                      CustomButton(
                        text: AppStrings.next,
                        onPressed: () {
                          print('${AppStrings.selectedTopicsLog}${state.selectedTopics}');
                          Navigator.pushNamed(
                              context, RoutesName.newsSourceScreen);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
