part of 'app_cubit.dart';

@immutable
class AppState {
  const AppState({this.status = .initial});

  final Status status;
}
