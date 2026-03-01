import 'package:flutter/material.dart';
import 'package:rick_and_morty/src/feature/app/initialization/composition_root.dart';
import 'package:rick_and_morty/src/feature/app/presentation/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repositories = await CompositionRoot.compose();
  runApp(App(repositories: repositories));
}
