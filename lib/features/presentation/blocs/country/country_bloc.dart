import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/features/data/model/select_country_model.dart';
import 'package:news_app/features/presentation/blocs/country/country_event.dart';
import 'package:news_app/features/presentation/blocs/country/country_state.dart';

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  List<Country> allCountries = [];

  CountryBloc() : super(CountryLoading()) {
    on<FetchCountries>(_onFetchCountries);
    on<FilterCountries>(_onFilterCountries);
    on<SaveSelectedCountry>(_onSaveSelectedCountry);
    on<ResetCountryState>(_onResetCountryState);
  }


  void _onResetCountryState(
      ResetCountryState event, Emitter<CountryState> emit) {
    if (allCountries.isNotEmpty) {
      emit(CountryLoaded(allCountries, allCountries: allCountries));
    } else {
      emit(CountryLoading());
      add(FetchCountries());
    }
  }

  Future<void> _onFetchCountries(
    FetchCountries event,
    Emitter<CountryState> emit,
  ) async {
    emit(CountryLoading());
    try {
      final response = await http.get(
        Uri.parse('https://restcountries.com/v2/all?fields=name,alpha2Code'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        final countries = data.map((j) => Country.fromJson(j)).toList();

        allCountries = countries;

        emit(CountryLoaded(countries, allCountries: countries));
      } else {
        emit(CountryError('Failed to load countries'));
      }
    } catch (e) {
      emit(CountryError('Failed to load countries: ${e.toString()}'));
    }
  }

  void _onFilterCountries(FilterCountries event, Emitter<CountryState> emit) {
    final currentState = state;
    if (currentState is CountryLoaded) {
      final filtered = currentState.allCountries.where((country) {
        return country.name.toLowerCase().contains(event.query.toLowerCase());
      }).toList();

      emit(CountryLoaded(filtered, allCountries: currentState.allCountries));
    }
  }

  Future<void> _onSaveSelectedCountry(
    SaveSelectedCountry event,
    Emitter<CountryState> emit,
  ) async {
    try {
      await FirebaseFirestore.instance
          .collection('country')
          .doc(event.uid)
          .set({'country': event.countryName}, SetOptions(merge: true));

      emit(CountrySaved());
    } catch (e) {
      emit(CountryError('Failed to save country: ${e.toString()}'));
    }
  }
}
