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
    context.read<CountryBloc>().add(FetchCountries());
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
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Text(
                    'Select your Country',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14.0),
                  child: CustomSearchBar(
                    controller: searchController,
                    onChanged: filterCountries,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: BlocBuilder<CountryBloc, CountryState>(
                    builder: (context, state) {
                      if (state is CountryLoading) {
                        return Center(child: CircularProgressIndicator());
                      } else if (state is CountryError) {
                        return Center(child: Text('Error: ${state.message}'));
                      } else if (state is CountryLoaded) {
                        return ListView.builder(
                          itemCount: state.countries.length,
                          itemBuilder: (context, index) {
                            final country = state.countries[index];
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
                        return Center(child: Text('No countries found'));
                      }
                    },
                  ),
                ),
                const SizedBox(height: 20),
                BlocListener<CountryBloc, CountryState>(
                  listener: (context, state) {
                    if (state is CountrySaved) {
                      Navigator.pushNamed(
                          context, RoutesName.chooseTopicsScreen);
                    } else if (state is CountryError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.message)),
                      );
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14.0),
                    child: CustomButton(
                      text: 'Next',
                      onPressed: () {
                        final selectedCountry = searchController.text.trim();
                    
                        if (selectedCountry.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Please select a country.')),
                          );
                          return;
                        }
                    
                        final uid = FirebaseAuth.instance.currentUser?.uid;
                    
                        if (uid == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('User not logged in.')),
                          );
                          return;
                        }
                        context.read<CountryBloc>().add(
                            SaveSelectedCountry(
                                uid: uid, countryName: selectedCountry));
                      },
                    ),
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
