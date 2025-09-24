import 'package:clot/features/auth/domain/repository/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _repo;

  AuthBloc(this._repo) : super(AuthInitial()) {
    on<AuthStarted>((event, emit) async {
      await emit.forEach<User?>(
        _repo.authStateChanges,
        onData: (user) => user != null ? Authenticated(user) : Unauthenticated(),
      );
    });

    // Login
    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());
      final user = await _repo.login(event.email, event.password);
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(AuthError("Login failed"));
      }
    });

    // Register
    on<RegisterRequested>((event, emit) async {
      emit(AuthLoading());
      final user =
          await _repo.register(event.name, event.email, event.password);
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(AuthError("Register failed"));
      }
    });

    // Logout
    on<LogoutRequested>((event, emit) async {
      await _repo.logout();
      emit(Unauthenticated());
    });
  }
}
