import 'package:dio/dio.dart';
import 'package:flutter_template/shared/config/app_env.dart';
import 'package:flutter_template/data/http/dio_provider.dart';
import 'package:flutter_template/data/repositories/user_repository.dart';
import 'package:get_it/get_it.dart';

/// Registers all data-layer singletons. Called from [main] AFTER:
///   - IPreferenceService is registered,
///   - ILogger is registered,
///   - AppEnv is registered.
void registerDataModule() {
  final getIt = GetIt.I;
  final env = getIt<AppEnv>();

  getIt.registerSingleton<Dio>(buildDio(env));

  // Repositories
  getIt.registerSingleton<UserRepository>(UserRepository());
}
