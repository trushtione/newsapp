class Country {
  final String name;
  final String alpha2Code;
  final String flagUrl;
  

  Country({
    required this.name,
    required this.alpha2Code,
    required this.flagUrl,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['name'],
      alpha2Code: json['alpha2Code'],
      flagUrl: 'https://flagcdn.com/w320/${json['alpha2Code'].toLowerCase()}.png',
    );
  }
}
