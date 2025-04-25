import 'package:equatable/equatable.dart';
import 'package:news_app/features/data/model/select_country_model.dart';

abstract class CountryState extends Equatable {
  @override
  List<Object> get props => [];
}

class CountryLoading extends CountryState {}

class CountryLoaded extends CountryState {
  final List<Country> filteredCountries;
  final List<Country> allCountries;

  CountryLoaded(this.filteredCountries, {required this.allCountries});
}


class CountryError extends CountryState {
  final String message;

  CountryError(this.message);

  @override
  List<Object> get props => [message];
}
class CountrySaved extends CountryState {}

class CountrySaveError extends CountryState {
  final String message;

  CountrySaveError(this.message);

  @override
  List<Object> get props => [message];
}
