import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'core/localization/localization_cubit.dart';
import 'core/localization/generated/app_localizations.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/data/repositories/mock_auth_repository.dart';

void main() {
  runApp(const StitchLinkApp());
}

class StitchLinkApp extends StatelessWidget {
  const StitchLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LocalizationCubit()),
        BlocProvider(create: (context) => AuthCubit(MockAuthRepository())),
      ],
      child: BlocBuilder<LocalizationCubit, LocalizationState>(
        builder: (context, state) {
          return MaterialApp.router(
            title: 'StitchLink',
            debugShowCheckedModeBanner: false,

            // Theme
            theme: AppTheme.lightTheme,

            // Localization
            locale: state.locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,

            // Routing
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}
