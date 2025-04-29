import 'package:equatable/equatable.dart';

abstract class CountryEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchCountries extends CountryEvent {}

class FilterCountries extends CountryEvent {
  final String query;

  FilterCountries(this.query);

  @override
  List<Object> get props => [query];
}

class ResetCountryState extends CountryEvent {}

class SaveSelectedCountry extends CountryEvent {
  final String countryName;
  final String uid;

  SaveSelectedCountry({required this.countryName, required this.uid});

  @override
  List<Object> get props => [countryName, uid];
}

