import 'package:ayudas_la_virginia/src/feature/app/injection_container.dart';
import 'package:ayudas_la_virginia/src/feature/home/presentation/cubit/home_cubit.dart';

void initializeHomeContainer() {
  sl.registerFactory<HomeCubit>(() => HomeCubit());
}
