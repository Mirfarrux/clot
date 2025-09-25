import 'package:clot/core/app/bloc/theme_bloc/theme_cubit.dart';
import 'package:clot/core/app/cache/cache_helper.dart';
import 'package:clot/features/auth/data/repository/auth_repository_impl.dart';
import 'package:clot/features/auth/data/source/auth_data_source.dart';
import 'package:clot/features/auth/domain/repository/auth_repository.dart';
import 'package:clot/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:clot/features/profile/data/repository/profile_repository_impl.dart';
import 'package:clot/features/profile/data/source/profile_remote_data_source.dart';
import 'package:clot/features/profile/domain/repository/profile_repository.dart';
import 'package:clot/features/profile/domain/usecases/get_user_usecase.dart';
import 'package:clot/features/profile/domain/usecases/update_user_usecase.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'injection_container.main.dart';