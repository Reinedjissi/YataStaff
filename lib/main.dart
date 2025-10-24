import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:yatastaff/routes.dart';
import 'package:yatastaff/blocs/presence/presence_bloc.dart';
import 'package:yatastaff/blocs/presence/presence_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialiser la localisation des dates (en français)
  await initializeDateFormatting('fr_FR', null);

  // Démarrer l'application
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PresenceBloc>(
          create: (_) => PresenceBloc()..add(const LoadPresenceData()),
        ),
      ],
      child: MaterialApp(
        title: 'YataStaff',
        debugShowCheckedModeBanner: false,

        // ✅ Localisation
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],

        supportedLocales: const [
          Locale('fr', 'FR'),
          Locale('en', 'US'),
        ],

        // ✅ Routes
        initialRoute: AppRoutes.splash,
        routes: AppRoutes.routes,
      ),
    );
  }
}
