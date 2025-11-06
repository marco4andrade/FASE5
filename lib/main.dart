import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/di/presentation_layer_providers.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    MultiProvider(
      providers: PresentationLayerProviders.providers,
      child: const Fase5App(),
    ),
  );
}
