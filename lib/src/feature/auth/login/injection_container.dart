import 'package:ayudas_la_virginia/src/feature/app/injection_container.dart';
import 'package:ayudas_la_virginia/src/feature/auth/login/presentation/cubit/login_cubit.dart';

void injectionLoginContainer() {
  sl.registerFactory<LoginCubit>(() => LoginCubit());
}
