import 'package:ayudas_la_virginia/src/feature/app/presentation/cubit/app_cubit.dart';
import 'package:ayudas_la_virginia/src/feature/home/injection_container.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

Future<void> initializeContainer() async {
  initializeHomeContainer();

  sl.registerLazySingleton<AppCubit>(() => AppCubit());
}
