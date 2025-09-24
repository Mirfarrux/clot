import 'package:clot/core/app/bloc/theme_bloc/theme_cubit.dart';
import 'package:clot/core/app/injections/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocScope extends StatelessWidget {
  final Widget child;
  const BlocScope({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [BlocProvider(create: (context) => lc<ThemeCubit>())], child: child);
  }
}
