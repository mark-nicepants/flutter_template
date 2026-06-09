import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:flutter_template/shared/config/app_env.dart';
import 'package:flutter_template/ui/features/dev/env_switcher_notifier.dart';
import 'package:flutter_template/ui/shared/state/app_env_provider.dart';

class EnvSwitcherPage extends HookConsumerWidget {
  const EnvSwitcherPage({super.key});

  static const String path = '/dev/env';
  static const String name = 'dev.env';

  static GoRoute route() => GoRoute(
    path: path,
    name: name,
    builder: (context, state) => const EnvSwitcherPage(),
  );

  static void go(BuildContext context) => context.goNamed(name);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(envSwitcherProvider);
    final active = ref.watch(appEnvProvider).name;

    return Scaffold(
      appBar: AppBar(title: const Text('Environment')),
      body: selected.when(
        data: (selectedName) => ListView(
          children: [
            ListTile(
              dense: true,
              title: Text('Active: $active'),
              subtitle: const Text('Restart to apply a new selection.'),
            ),
            const Divider(),
            for (final n in AppEnv.knownNames)
              ListTile(
                title: Text(n),
                trailing: n == selectedName ? const Icon(Icons.check) : null,
                onTap: () async {
                  if (n == selectedName) return;
                  await ref.read(envSwitcherProvider.notifier).select(n);
                  if (!context.mounted) return;
                  await _showRestartDialog(context, n);
                },
              ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Future<void> _showRestartDialog(BuildContext context, String name) {
    return showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Restart required'),
        content: Text(
          'Selected environment changed to "$name". Close and reopen the app to apply.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
