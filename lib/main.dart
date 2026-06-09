import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';

import 'package:flutter_template/app.dart';
import 'package:flutter_template/data/di/data_module.dart';
import 'package:flutter_template/data/services/logger_service.dart';
import 'package:flutter_template/data/services/preference_service.dart';
import 'package:flutter_template/shared/config/app_env.dart';
import 'package:flutter_template/shared/contracts/i_logger.dart';
import 'package:flutter_template/shared/contracts/i_preference_service.dart';
import 'package:flutter_template/shared/inject.dart';
import 'package:flutter_template/ui/features/dev/env_switcher_notifier.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final getIt = GetIt.I;
  getIt.registerSingleton<IPreferenceService>(PreferenceService());
  getIt.registerSingleton<ILogger>(LoggerService());

  final selectedName =
      await inject<IPreferenceService>().readString(selectedEnvKey) ??
      AppEnv.fallbackName;
  final envName = AppEnv.knownNames.contains(selectedName)
      ? selectedName
      : AppEnv.fallbackName;
  final raw = await rootBundle.loadString('env/$envName.json');
  final env = AppEnv.fromJson(envName, jsonDecode(raw) as Map<String, Object?>);
  getIt.registerSingleton<AppEnv>(env);

  registerDataModule();

  runApp(const ProviderScope(child: App()));
}
