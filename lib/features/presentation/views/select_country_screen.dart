import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/country/country_bloc.dart';
import 'package:news_app/features/presentation/blocs/country/country_event.dart';
import 'package:news_app/features/presentation/blocs/country/country_state.dart';

class SelectCountryScreen extends StatefulWidget {
  @override
  _SelectCountryScreenState createState() => _SelectCountryScreenState();
}

class _SelectCountryScreenState extends State<SelectCountryScreen> {
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<CountryBloc>().add(FetchCountries());
  }

  void filterCountries(String query) {
    context.read<CountryBloc>().add(FilterCountries(query));
  }

  void selectCountry(String countryName) {
    searchController.text = countryName;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: Text('Select your Country'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          CustomSearchBar(
            controller: searchController,
            onChanged: filterCountries,
          ),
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
                        title: Text(country.name),
                        onTap: () {
                          selectCountry(country.name);
                        },
                      );
                    },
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChooseTopicsScreen(),
                    ),
                  );
                }),
          )
        ],
      ),
    );
  }
}
