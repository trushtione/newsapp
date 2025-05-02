export 'package:flutter/material.dart';

export 'package:flutter_bloc/flutter_bloc.dart';

export 'package:very_good_analysis/very_good_analysis.dart';
export 'package:firebase_auth/firebase_auth.dart';
export 'package:firebase_core/firebase_core.dart';
export 'package:news_app/firebase_options.dart';
export 'package:news_app/features/presentation/views/home_page.dart';
export 'package:news_app/features/presentation/auth/auth.dart';
export 'package:news_app/features/presentation/Widgets/widget_tree.dart';
export 'package:news_app/features/presentation/views/splash_screen.dart';
export 'package:news_app/features/presentation/views/login_screen.dart';
export 'package:news_app/features/presentation/views/signup_screen.dart';
export 'package:news_app/features/presentation/views/forgotpassword_screen.dart';
export 'package:news_app/features/presentation/views/reset_password_screen.dart';
export 'package:news_app/features/presentation/views/verification_screen.dart';
export 'package:news_app/features/presentation/views/congratulations_screen.dart';
export 'package:news_app/features/presentation/views/select_country_screen.dart';
export 'package:news_app/features/presentation/views/choosetopics_screen.dart';
export 'package:news_app/features/presentation/views/fillprofile_screen.dart';
export 'package:news_app/features/presentation/views/news_source_screen.dart';
export 'package:news_app/features/presentation/views/onboarding_screen.dart';
export 'package:news_app/features/presentation/views/bookmark_page.dart';
export 'package:news_app/features/presentation/views/explore_page.dart';
export 'package:news_app/features/presentation/views/search_by_topics_page.dart';
export 'package:news_app/features/presentation/views/authprofile_page.dart';
export 'package:news_app/features/presentation/views/editprofile_page.dart';
export 'package:news_app/features/presentation/views/create_news_page.dart';
export 'package:news_app/features/presentation/views/settings_page.dart';
export 'package:news_app/features/presentation/views/authorprofile1_page.dart';
export 'package:news_app/features/presentation/views/comment_page.dart';
export 'package:news_app/features/presentation/views/detailnews_page.dart';
export 'package:news_app/features/presentation/views/search_by_author_page.dart';
export 'package:news_app/features/presentation/views/search_by_news_page.dart';
export 'package:news_app/features/presentation/views/notification_page.dart';
export 'package:news_app/features/presentation/views/trending_page.dart';
export 'package:news_app/features/presentation/blocs/article_list/remote_article_event.dart';
export 'package:news_app/features/presentation/blocs/article_list/remote_article_state.dart';
export 'package:news_app/features/presentation/blocs/article_list/remote_article_bloc.dart';
export 'package:news_app/features/presentation/Widgets/custom_button.dart';
export 'package:flutter_native_splash/flutter_native_splash.dart';
export 'package:shared_preferences/shared_preferences.dart';
export 'package:news_app/features/presentation/Widgets/custom_text_field.dart';
export 'package:news_app/features/presentation/Widgets/custom_search_bar.dart';
export 'package:equatable/equatable.dart';
export 'dart:convert';
export 'dart:io';
export 'package:image_picker/image_picker.dart';
export 'package:image_picker/image_picker.dart' show ImageSource;
export 'package:news_app/features/domain/entities/colors.dart';



export 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_bloc.dart';
export 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_event.dart';

export 'package:news_app/features/data/repository/news_repository_impl.dart';
export 'package:news_app/features/presentation/blocs/news/news_bloc.dart';
export 'package:news_app/features/presentation/blocs/news/news_event.dart';



export 'package:news_app/features/presentation/blocs/auth/auth_bloc.dart';
export 'package:news_app/features/presentation/blocs/auth/auth_event.dart';
export 'package:news_app/features/presentation/blocs/auth/auth_state.dart';

export 'package:news_app/features/presentation/blocs/country/country_bloc.dart';
export 'package:news_app/features/presentation/blocs/country/country_event.dart';
export 'package:news_app/features/presentation/blocs/country/country_state.dart';

export 'package:news_app/features/presentation/blocs/explore/explore_bloc.dart';
export 'package:news_app/features/presentation/blocs/explore/explore_event.dart';
export 'package:news_app/features/presentation/blocs/explore/explore_state.dart';
export 'package:news_app/features/data/repository/explore_repository_impl.dart';

export 'package:news_app/features/presentation/blocs/notification/notification_bloc.dart';
export 'package:news_app/features/presentation/blocs/notification/notification_event.dart';
export 'package:news_app/features/presentation/blocs/notification/notification_state.dart';
export 'package:news_app/features/data/repository/notification_repository_impl.dart';
export 'package:cached_network_image/cached_network_image.dart';


export 'package:news_app/features/presentation/blocs/auth_verification/auth_verification_bloc.dart';
export 'package:news_app/features/presentation/blocs/auth_verification/auth_verification_event.dart';
export 'package:news_app/features/presentation/blocs/auth_verification/auth_verification_state.dart';
export 'package:news_app/features/data/repository/auth_repository_impl.dart';


export 'package:cloud_firestore/cloud_firestore.dart';
export 'package:firebase_storage/firebase_storage.dart';
export 'package:news_app/features/presentation/blocs/profile/profile_bloc.dart';
export 'package:news_app/features/presentation/blocs/profile/profile_state.dart';
export 'package:news_app/features/data/model/news_article_model.dart';
export 'package:news_app/features/domain/repository/bookmark_repository.dart';
export 'package:news_app/features/domain/repository/explore_repository.dart';

export 'package:news_app/features/domain/repository/news_repository.dart';
export 'package:news_app/features/presentation/blocs/search/search_bloc.dart';
export 'package:news_app/features/presentation/blocs/search/search_state.dart';
export 'package:news_app/features/data/repository/search_repo.dart';
export 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_bloc.dart';
export 'package:news_app/features/presentation/blocs/news_sources/news_source_bloc.dart';
export 'package:news_app/features/data/repository/author_repository.dart';
export 'package:news_app/features/presentation/blocs/author/author_bloc.dart';
export 'package:news_app/features/presentation/blocs/author/author_event.dart';
export 'package:news_app/features/presentation/blocs/author/author_state.dart';


export 'package:news_app/config/routes/routes_name.dart';
export 'package:flutter/services.dart';
export 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_state.dart';


export 'package:news_app/features/presentation/views/latest_news_page.dart';
export 'package:flutter_secure_storage/flutter_secure_storage.dart';
export 'package:news_app/features/presentation/blocs/create_news/create_news_bloc.dart';
export 'package:news_app/features/presentation/blocs/create_news/create_news_event.dart';
export 'package:news_app/features/presentation/blocs/create_news/create_news_state.dart';
export 'package:news_app/features/presentation/Widgets/app_page_padding.dart';

export 'package:news_app/core/app_strings/app_asset_strings.dart';
export 'package:news_app/core/app_strings/app_strings.dart';
export 'package:share_plus/share_plus.dart';
export 'package:news_app/core/constants/custom_snackbar.dart';
export 'package:news_app/core/constants/regex_patterns.dart';