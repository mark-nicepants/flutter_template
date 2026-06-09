// Enforces the architecture's layer-import direction and the
// "no inject<> / no get_it in widgets" rule.
//
// Run manually: `dart run tool/check_layer_boundaries.dart`
// Invoked from lefthook on pre-commit and pre-push.
//
// Exits 0 when clean, non-zero on any violation.

// ignore_for_file: avoid_print

import 'dart:io';

class LayerRule {
  const LayerRule(this.importerPrefix, this.forbiddenSubstring, this.reason);
  final String importerPrefix;
  final String forbiddenSubstring;
  final String reason;
}

const List<LayerRule> _importRules = [
  LayerRule(
    'lib/data/',
    'package:flutter_template/domain/',
    'data must not depend on domain',
  ),
  LayerRule(
    'lib/data/',
    'package:flutter_template/ui/',
    'data must not depend on ui',
  ),
  LayerRule(
    'lib/domain/',
    'package:flutter_template/ui/',
    'domain must not depend on ui',
  ),
  LayerRule(
    'lib/ui/',
    'package:flutter_template/data/',
    'ui must not depend on data',
  ),
  LayerRule(
    'lib/shared/',
    'package:flutter_template/data/',
    'shared must not depend on data',
  ),
  LayerRule(
    'lib/shared/',
    'package:flutter_template/domain/',
    'shared must not depend on domain',
  ),
  LayerRule(
    'lib/shared/',
    'package:flutter_template/ui/',
    'shared must not depend on ui',
  ),
];

final RegExp _widgetExtends = RegExp(
  r'\bextends\s+(?:Stateless|Stateful|Consumer|HookConsumer|Hook)Widget\b',
);

bool _isImportLine(String line) {
  final trimmed = line.trimLeft();
  return trimmed.startsWith('import ') || trimmed.startsWith('import\t');
}

bool _isCommentLine(String line) {
  final trimmed = line.trimLeft();
  return trimmed.startsWith('//');
}

Future<void> main() async {
  final libDir = Directory('lib');
  if (!libDir.existsSync()) {
    stderr.writeln('lib/ directory not found');
    exit(2);
  }

  final violations = <String>[];

  await for (final entity in libDir.list(recursive: true, followLinks: false)) {
    if (entity is! File) continue;
    if (!entity.path.endsWith('.dart')) continue;
    final rel = entity.path.replaceAll(r'\', '/');
    final content = await entity.readAsString();
    final lines = content.split('\n');

    for (final rule in _importRules) {
      if (!rel.startsWith(rule.importerPrefix)) continue;
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (!_isImportLine(line)) continue;
        if (line.contains(rule.forbiddenSubstring)) {
          violations.add(_format(rel, i + 1, rule.reason, line));
        }
      }
    }

    if (rel.startsWith('lib/ui/') && _widgetExtends.hasMatch(content)) {
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (_isCommentLine(line)) continue;
        if (line.contains('inject<')) {
          violations.add(
            _format(
              rel,
              i + 1,
              'widgets must not call inject<>; use a Riverpod provider/notifier',
              line,
            ),
          );
        }
        if (_isImportLine(line) && line.contains('package:get_it')) {
          violations.add(
            _format(rel, i + 1, 'widgets must not import package:get_it', line),
          );
        }
      }
    }
  }

  if (violations.isEmpty) {
    print('layer-boundary check: clean');
    return;
  }

  stderr.writeln('layer-boundary check: ${violations.length} violation(s)\n');
  for (final v in violations) {
    stderr.writeln(v);
  }
  exit(1);
}

String _format(String path, int line, String reason, String source) =>
    '  $path:$line  $reason\n      ${source.trim()}\n';
