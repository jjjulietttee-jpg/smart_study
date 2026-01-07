import 'package:flutter/material.dart';
import 'core/bloc/bloc_providers.dart';
import 'core/navigation/presentation/widgets/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  BlocProviders.setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Smart Study',
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return BlocProviders.wrapWithProviders(
          context: context,
          child: child ?? const SizedBox(),
        );
      },
    );
  }
}