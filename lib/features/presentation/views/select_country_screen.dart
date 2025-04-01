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
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: Text('Select your Country'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: CustomSearchBar(
              controller: searchController,
              onChanged: filterCountries,
            ),
          ),
          Expanded(
            child: BlocBuilder<CountryBloc, CountryState>(
              builder: (context, state) {
                if (state is CountryLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (state is CountryError) {
                  return Center(child: Text('Error: ${state.message}'));
                } else if (state is CountryLoaded) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: ListView.builder(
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
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                          tileColor: _selectedCountry == country.name
                              ? Colors.blue
                              : Colors.transparent,
                          onTap: () {
                            selectCountry(country.name);
                          },
                        );
                      },
                    ),
                  );
                }else {
                  return Center(child: Text('No countries found'));
                }
              },
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomButton(
                text: 'Next',
                onPressed: () {
                  print('Selected country: ${searchController.text}');
                  Navigator.pushReplacementNamed(context, RoutesName.chooseTopicsScreen);
                }),
          )
        ],
      ),
    );
  }
}
