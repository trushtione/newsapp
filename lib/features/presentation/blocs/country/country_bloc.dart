import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/data/model/select_country_model.dart';
import 'package:news_app/features/presentation/blocs/country/country_event.dart';
import 'package:news_app/features/presentation/blocs/country/country_state.dart';
import 'package:news_app/features/presentation/views/select_country_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  List<Country> allCountries = [];

  CountryBloc() : super(CountryLoading()) {
    on<FetchCountries>(_onFetchCountries);
    on<FilterCountries>(_onFilterCountries);
  }

  Future<void> _onFetchCountries(
      FetchCountries event, Emitter<CountryState> emit) async {
    emit(CountryLoading());
    try {
      final response = await http.get(Uri.parse('https://restcountries.com/v2/all'));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        allCountries = data.map((json) => Country.fromJson(json)).toList();
        emit(CountryLoaded(allCountries));
      } else {
        emit(CountryError('Failed to load countries'));
      }
    } catch (e) {
      emit(CountryError('Failed to load countries: ${e.toString()}'));
    }
  }

  void _onFilterCountries(
      FilterCountries event, Emitter<CountryState> emit) {
    final filteredCountries = allCountries.where((country) {
      return country.name.toLowerCase().contains(event.query.toLowerCase());
    }).toList();
    emit(CountryLoaded(filteredCountries));
  }
}
