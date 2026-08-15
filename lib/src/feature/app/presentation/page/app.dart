import 'package:ayudas_la_virginia/src/core/router/router.dart';
import 'package:flutter/material.dart';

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
    return MaterialApp.router(
      title: 'Ayudas La Virginia',
      debugShowCheckedModeBanner: false,
      routerConfig: _appRouter.router,
    );
  }
}