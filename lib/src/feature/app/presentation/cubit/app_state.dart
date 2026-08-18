part of 'app_cubit.dart';

@immutable
class AppState {
  const AppState({this.status = .initial, this.themeMode = 0});

  final Status status;
  final int themeMode;

  AppState copyWith({Status? status, int? themeMode}) {
    return AppState(
      status: status ?? this.status,
      themeMode: themeMode ?? this.themeMode,
    );
  }
}
