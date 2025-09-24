import 'package:clot/core/app/bloc/theme_bloc/theme_cubit.dart';
import 'package:clot/core/app/cache/cache_helper.dart';
import 'package:clot/features/auth/data/source/auth_data_source.dart';
import 'package:clot/features/auth/domain/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'injection_container.main.dart';