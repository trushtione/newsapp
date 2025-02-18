import 'package:news_app/export.dart';
import 'package:http/http.dart' as http;

class Country {
  final String name;
  final String alpha2Code;
  final String flagUrl;

  Country({required this.name, required this.alpha2Code, required this.flagUrl});

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['name'],
      alpha2Code: json['alpha2Code'],
      flagUrl: 'https://flagcdn.com/w320/${json['alpha2Code'].toLowerCase()}.png',
    );
  }
}

Future<List<Country>> fetchCountries() async {
  final response = await http.get(
    Uri.parse('https://restcountries.com/v2/all'),
  );

  if (response.statusCode == 200) {
    List<dynamic> data = json.decode(response.body);
    return data.map((json) => Country.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load countries');
  }
}

class select_country_screen extends StatefulWidget {
  @override
  _SelectCountryScreenState createState() => _SelectCountryScreenState();
}

class _SelectCountryScreenState extends State<select_country_screen> {
  late Future<List<Country>> futureCountries;
  List<Country> displayedCountries = [];
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    futureCountries = fetchCountries();
    futureCountries.then((countries) {
      setState(() {
        displayedCountries = countries;
      });
    });
  }

  void filterCountries(String query) {
    final filtered = displayedCountries.where((country) {
      final countryName = country.name.toLowerCase();
      final input = query.toLowerCase();
      return countryName.contains(input);
    }).toList();

    setState(() {
      displayedCountries = filtered;
    });
  }

  void selectCountry(String countryName) {
    searchController.text = countryName;
    setState(() {
      displayedCountries = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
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
          // Padding(
          //   padding: const EdgeInsets.all(16.0),
          //   child: TextField(
          //     controller: searchController,
          //     onChanged: filterCountries,
          //     decoration: InputDecoration(
          //       suffix: Icon(Icons.search),
          //       hintText: 'Search',
          //       border: OutlineInputBorder(
          //         borderRadius: BorderRadius.circular(10),
          //       ),
          //     ),
          //   ),
          // ),
          Expanded(
            child: FutureBuilder<List<Country>>(
              future: futureCountries,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text('No countries found'));
                } else {
                  return ListView.builder(
                    itemCount: displayedCountries.length,
                    itemBuilder: (context, index) {
                      final country = displayedCountries[index];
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
                }
              },
            ),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomButton(text: 'Next', onPressed: (){
              print('Selected country: ${searchController.text}');
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => choosetopics_screen(),
                ),
              );
            }),
          )
          // Padding(
          //   padding: const EdgeInsets.all(16.0),
          //   child: SizedBox(
          //     width: double.infinity, 
          //     child: ElevatedButton(
          //       onPressed: searchController.text.isNotEmpty
          //           ? () {
          //               print('Selected country: ${searchController.text}');
          //               Navigator.push(
          //                 context,
          //                 MaterialPageRoute(
          //                   builder: (context) => choosetopics_screen(),
          //                 ),
          //               );
          //             }
          //           : null, 
          //       style: ElevatedButton.styleFrom(
          //         padding: const EdgeInsets.symmetric(vertical: 16), 
          //         backgroundColor: searchController.text.isNotEmpty
                      // ? Color(0xFF1877F2)
          //             : Colors.grey, 
          //         shape: RoundedRectangleBorder(
          //           borderRadius: BorderRadius.circular(8),
          //         ),
          //       ),
          //       child: const Text(
          //         'Next',
          //         style: TextStyle(fontSize: 16, color: Colors.white),
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
