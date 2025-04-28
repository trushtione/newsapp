import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/export.dart';

class SelectCountryScreen extends StatefulWidget {
  const SelectCountryScreen({super.key});

  @override
  _SelectCountryScreenState createState() => _SelectCountryScreenState();
}

class _SelectCountryScreenState extends State<SelectCountryScreen> {
  final TextEditingController searchController = TextEditingController();
  String? _selectedCountry;

  @override
  void initState() {
    super.initState();
    final bloc = context.read<CountryBloc>();
    final state = bloc.state;

    if (state is! CountryLoaded || state.filteredCountries.isEmpty) {
      bloc.add(FetchCountries());
    } else if (state is CountrySaved) {
      bloc.add(FilterCountries(''));
    }
  }

  void filterCountries(String query) {
    context.read<CountryBloc>().add(FilterCountries(query));
  }

  void selectCountry(String countryName) {
    setState(() {
      _selectedCountry = countryName;
      searchController.text = countryName;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: SafeArea(
          child: AppPagePadding(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Text(
                    AppStrings.selectYourCountry,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                CustomSearchBar(
                  controller: searchController,
                  onChanged: filterCountries,
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: BlocBuilder<CountryBloc, CountryState>(
                    buildWhen: (previous, current) => current is! CountrySaved,
                    builder: (context, state) {
                      if (state is CountryLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is CountryError) {
                        return Center(child: Text('${AppStrings.error}: ${state.message}'));
                      } else if (state is CountryLoaded) {
                        return ListView.builder(
                          itemCount: state.filteredCountries.length,
                          itemBuilder: (context, index) {
                            final country = state.filteredCountries[index];
                            return ListTile(
                              leading: Image.network(
                                country.flagUrl,
                                width: 32,
                                height: 32,
                              ),
                              title: Text(
                                country.name,
                                style: TextStyle(
                                  color: _selectedCountry == country.name
                                      ? AppColors.backgroundColor
                                      : AppColors.textColor,
                                ),
                              ),
                              tileColor: _selectedCountry == country.name
                                  ? AppColors.primaryColor
                                  : Colors.transparent,
                              onTap: () {
                                selectCountry(country.name);
                              },
                            );
                          },
                        );
                      } else {
                        return Center(child: Text(AppStrings.noCountriesFound));
                      }
                    },
                  ),
                ),
                const SizedBox(height: 24),
                BlocListener<CountryBloc, CountryState>(
                  listener: (context, state) {
                    if (state is CountrySaved) {
                      Navigator.pushNamed(
                        context,
                        RoutesName.chooseTopicsScreen,
                      );
                    } else if (state is CountryError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.message)),
                      );
                    }
                  },
                  child: CustomButton(
                    text: AppStrings.next,
                    onPressed: () {
                      final selectedCountry = searchController.text.trim();

                      if (selectedCountry.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(AppStrings.pleaseSelectCountry)),
                        );
                        return;
                      }

                      final uid = FirebaseAuth.instance.currentUser?.uid;

                      if (uid == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(AppStrings.userNotLoggedIn)),
                        );
                        return;
                      }
                      context.read<CountryBloc>().add(SaveSelectedCountry(
                          uid: uid, countryName: selectedCountry));
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
