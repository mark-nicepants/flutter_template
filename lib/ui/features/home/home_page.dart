import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:flutter_template/ui/features/dev/env_switcher_page.dart';
import 'package:flutter_template/ui/features/home/home_notifier.dart';
import 'package:flutter_template/ui/shared/error_messages.dart';

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  static const String path = '/';
  static const String name = 'home';

  static GoRoute route() => GoRoute(
    path: path,
    name: name,
    builder: (context, state) => const HomePage(),
  );

  static void go(BuildContext context) => context.goNamed(name);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Template')),
      body: Center(
        child: user.when(
          data: (u) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Hello, ${u.name}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              if (u.email != null) ...[
                const SizedBox(height: 8),
                Text(u.email!),
              ],
            ],
          ),
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text(errorMessage(e)),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => EnvSwitcherPage.go(context),
        tooltip: 'Environment',
        child: const Icon(Icons.settings),
      ),
    );
  }
}
