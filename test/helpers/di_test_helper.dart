import 'package:dio/dio.dart';
import 'package:flutter_template/data/repositories/user_repository.dart';
import 'package:flutter_template/data/services/in_memory_preference_service.dart';
import 'package:flutter_template/data/services/noop_logger.dart';
import 'package:flutter_template/shared/config/app_env.dart';
import 'package:flutter_template/shared/contracts/i_logger.dart';
import 'package:flutter_template/shared/contracts/i_preference_service.dart';
import 'package:get_it/get_it.dart';

/// Sets up a clean GetIt scope for a test. Pass overrides to swap in mocks.
Future<void> setupTestDi({
  IPreferenceService? prefs,
  ILogger? logger,
  AppEnv? env,
  Dio? dio,
  UserRepository? userRepository,
}) async {
  await GetIt.I.reset();
  GetIt.I.registerSingleton<IPreferenceService>(
    prefs ?? InMemoryPreferenceService(),
  );
  GetIt.I.registerSingleton<ILogger>(logger ?? const NoopLogger());
  GetIt.I.registerSingleton<AppEnv>(
    env ?? AppEnv('test', 'http://test.local', false),
  );
  GetIt.I.registerSingleton<Dio>(dio ?? Dio());
  GetIt.I.registerSingleton<UserRepository>(userRepository ?? UserRepository());
}

Future<void> tearDownTestDi() async {
  await GetIt.I.reset();
}
