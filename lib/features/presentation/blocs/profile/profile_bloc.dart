import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(ProfileState());

  @override
  Stream<ProfileState> mapEventToState(ProfileEvent event) async* {
    if (event is ProfileImageChanged) {
      yield state.copyWith(profileImage: event.image);
    } else if (event is UsernameChanged) {
      yield state.copyWith(username: event.username);
    } else if (event is FullNameChanged) {
      yield state.copyWith(fullName: event.fullName);
    } else if (event is EmailChanged) {
      yield state.copyWith(email: event.email);
    } else if (event is PhoneChanged) {
      yield state.copyWith(phone: event.phone);
    } 
    else if (event is BioChanged) {
      yield state.copyWith(bio: event.bio);
    }
    else if (event is WebsiteChanged) {
      yield state.copyWith(website: event.website);
    }
    else if (event is SubmitProfile) {
      yield ProfileSubmitting();
      try {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .set({
          'username': state.username,
          'fullName': state.fullName,
          'email': state.email,
          'phone': state.phone,
          'bio': state.bio,
          'website': state.website,
        });
        yield ProfileSubmitSuccess();
      } catch (e) {
        yield ProfileSubmitFailure(errorMessage: e.toString());
      }
    }
  }
}
