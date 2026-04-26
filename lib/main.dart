import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task1/core/di/service_locator.dart';
import 'package:test_task1/routing/app_router.dart';
import 'package:test_task1/state/profile_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(const CapabilityRoutingApp());
}

class CapabilityRoutingApp extends StatelessWidget {
  const CapabilityRoutingApp({super.key});

  @override
  Widget build(BuildContext context) {
    final profileCubit = getIt<ProfileCubit>();
    final router = AppRouter(
      profileCubit: profileCubit,
      accessPolicy: getIt(),
    ).router;

    return BlocProvider.value(
      value: profileCubit,
      child: MaterialApp.router(
        title: 'Capability Routing Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.indigo,
            brightness: Brightness.light,
          ),
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.indigo,
            brightness: Brightness.dark,
          ),
        ),
        themeMode: ThemeMode.system,
        routerConfig: router,
      ),
    );
  }
}
