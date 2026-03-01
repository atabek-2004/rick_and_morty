import 'package:flutter/material.dart';
import 'package:rick_and_morty/src/core/containers/dependencies_container.dart';

class DependenciesScope extends InheritedWidget {
  const DependenciesScope({
    super.key,
    required this.dependencies,
    required super.child,
  });

  final DependenciesContainer dependencies;

  static DependenciesContainer of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<DependenciesScope>();
    assert(scope != null, 'DependenciesScope not found in context');
    return scope!.dependencies;
  }

  @override
  bool updateShouldNotify(DependenciesScope oldWidget) =>
      dependencies != oldWidget.dependencies;
}
