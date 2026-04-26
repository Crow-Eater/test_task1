import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_task1/data/profile_repository.dart';
import 'package:test_task1/data/shared_prefs_profile_repository.dart';
import 'package:test_task1/domain/access_policy.dart';
import 'package:test_task1/state/profile_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  if (getIt.isRegistered<ProfileCubit>()) {
    await getIt<ProfileCubit>().close();
  }
  await getIt.reset();

  final preferences = await SharedPreferences.getInstance();

  getIt
    ..registerSingleton<ProfileRepository>(
      SharedPrefsProfileRepository(preferences),
    )
    ..registerSingleton(AccessPolicy())
    ..registerSingleton(
      ProfileCubit(repository: getIt<ProfileRepository>())..initialize(),
    );
}
