import 'package:clot/features/auth/domain/repository/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _repo;

  AuthBloc(this._repo) : super(AuthInitial()) {
    // Stream bilan user tekshirish (bloklamasdan)
    on<AuthStarted>((event, emit) {
      _repo.authStateChanges.listen((user) {
        if (user != null) {
          emit(Authenticated(user));
        } else {
          emit(Unauthenticated());
        }
      });
    });

    // Email login
    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await _repo.login(event.email, event.password);
        if (user != null) {
          emit(Authenticated(user));
        } else {
          emit(AuthError("Login failed"));
        }
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    // Register
    on<RegisterRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final user =
            await _repo.register(event.name, event.email, event.password);
        if (user != null) {
          emit(Authenticated(user));
        } else {
          emit(AuthError("Register failed"));
        }
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    // Google login
    on<GoogleSignInRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await _repo.signInWithGoogle();
        if (user != null) emit(Authenticated(user));
        else emit(AuthError("Google sign-in failed"));
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    // Facebook login
    on<FacebookSignInRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await _repo.signInWithFacebook();
        if (user != null) emit(Authenticated(user));
        else emit(AuthError("Facebook sign-in failed"));
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    // Logout
    on<LogoutRequested>((event, emit) async {
      await _repo.logout();
      emit(Unauthenticated());
    });
  }
}
