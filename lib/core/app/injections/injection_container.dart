import 'package:clot/core/app/bloc/theme_bloc/theme_cubit.dart';
import 'package:clot/core/app/cache/cache_helper.dart';
import 'package:clot/features/address/data/repository/address_repository_impl.dart';
import 'package:clot/features/address/data/source/address_remote_data_source.dart';
import 'package:clot/features/address/domain/repository/address_repository.dart';
import 'package:clot/features/address/domain/usecases/add_address_usecase.dart';
import 'package:clot/features/address/domain/usecases/delete_address_usecase.dart';
import 'package:clot/features/address/domain/usecases/get_addresses_usecase.dart';
import 'package:clot/features/address/domain/usecases/update_address_usecase.dart';
import 'package:clot/features/address/presentation/bloc/address_bloc.dart';
import 'package:clot/features/auth/data/repository/auth_repository_impl.dart';
import 'package:clot/features/auth/data/source/auth_data_source.dart';
import 'package:clot/features/auth/domain/repository/auth_repository.dart';
import 'package:clot/features/auth/presentation/bloc/auth_bloc.dart';

// ✅ HELP feature
import 'package:clot/features/help/data/repository/message_repository_impl.dart';
import 'package:clot/features/help/data/source/message_remote_data_source.dart';
import 'package:clot/features/help/domain/repository/message_repository.dart';
import 'package:clot/features/help/domain/usecases/get_message_usecase.dart';
import 'package:clot/features/help/domain/usecases/send_message_usecase.dart';
import 'package:clot/features/help/presentation/bloc/message_bloc.dart';

// ✅ HOME feature
import 'package:clot/features/home/data/repos/home_repo_impl.dart';
import 'package:clot/features/home/data/sources/home_remote_source.dart';
import 'package:clot/features/home/domain/repos/home_repo.dart';
import 'package:clot/features/home/domain/usecases/get_categories.dart';
import 'package:clot/features/home/data/repos/product_repostoriy_impl.dart';
import 'package:clot/features/home/data/sources/product_remote_data_source.dart';
import 'package:clot/features/home/domain/repos/product_repository.dart';
import 'package:clot/features/home/domain/usecases/get_products.dart';
import 'package:clot/features/home/presentation/bloc/home_bloc.dart';

// ✅ PAYMENT feature
import 'package:clot/features/payment/data/repository/payment_repository_impl.dart';
import 'package:clot/features/payment/domain/repository/payment_repository.dart';
import 'package:clot/features/payment/domain/usecases/add_card_usecase.dart';
import 'package:clot/features/payment/domain/usecases/get_cards_usecase.dart';
import 'package:clot/features/payment/domain/usecases/remove_card_usecase.dart';
import 'package:clot/features/payment/presentation/bloc/payment_bloc.dart';

// ✅ PROFILE feature
import 'package:clot/features/profile/data/repository/profile_repository_impl.dart';
import 'package:clot/features/profile/data/source/profile_remote_data_source.dart';
import 'package:clot/features/profile/domain/repository/profile_repository.dart';
import 'package:clot/features/profile/domain/usecases/get_user_usecase.dart';
import 'package:clot/features/profile/domain/usecases/update_user_usecase.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'injection_container.main.dart';
