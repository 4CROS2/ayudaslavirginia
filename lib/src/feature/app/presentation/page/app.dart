import 'package:ayudas_la_virginia/src/core/router/router.dart';
import 'package:ayudas_la_virginia/src/feature/app/injection_container.dart';
import 'package:ayudas_la_virginia/src/feature/app/presentation/cubit/app_cubit.dart';
import 'package:core_foundation/core_foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AyudasApp extends StatefulWidget {
  const AyudasApp({super.key});

  @override
  State<AyudasApp> createState() => _AyudasAppState();
}

class _AyudasAppState extends State<AyudasApp> {
  late final AppRouter _appRouter;
  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AppCubit>(
      create: (_) => sl<AppCubit>(),
      child: BlocBuilder<AppCubit, AppState>(
        builder: (BuildContext context, AppState state) {
          return MaterialApp.router(
            theme: LightTheme.instance.data,
            darkTheme: DarkTheme.instance.data,
            themeMode: ThemeMode.values[state.themeMode],
            title: 'Ayudas La Virginia',
            debugShowCheckedModeBanner: false,
            routerConfig: _appRouter.router,
          );
        },
      ),
    );
  }
}
