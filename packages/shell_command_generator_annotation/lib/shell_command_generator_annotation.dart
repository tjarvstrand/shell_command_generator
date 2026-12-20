import 'dart:io';

import 'package:meta/meta_meta.dart';

export 'dart:async' show StreamSubscription;

export 'package:meta/meta.dart' show protected;

/// An annotation indicating that a variable's value should be derived from a shell command.
///
/// By default trims whitespace from the output. If you want to preserve whitespace, set [trim] to false.
///
/// See [Process.run] for more information on other parameters.
@Target({TargetKind.topLevelVariable, TargetKind.getter, TargetKind.field, TargetKind.method, TargetKind.function})
class Shell {
  /// Creates a shell command.
  const Shell(
    this.command, {
    this.arguments = const [],
    this.workingDirectory,
    this.environment = const {},
    this.includeParentEnvironment = true,
    this.runInShell = false,
    this.trim = true,
  });

  /// The command to run.
  final String command;

  /// Command arguments.
  final List<String> arguments;

  /// Directory where the command will be run.
  final String? workingDirectory;

  /// Environment variables to be set when running the command.
  final Map<String, String> environment;

  /// Whether or not to include environment variables from.
  final bool includeParentEnvironment;

  /// Whether to run in a system shell, see Process.run.
  final bool runInShell;

  /// Whether to trim whitespace from the command result.
  final bool trim;
}
