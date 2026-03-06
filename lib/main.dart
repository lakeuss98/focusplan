import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// Importations des Cubits et Repositories
import 'package:focusplan/core/const/app_bloc_observer;dart';
import 'package:focusplan/core/internet/internet_cubit.dart';
import 'package:focusplan/core/l10n/app_localizations.dart';
import 'package:focusplan/core/localization/local_cubit.dart';
import 'package:focusplan/core/styles/app_theme.dart' show AppTheme;
import 'package:focusplan/core/theme/theme_cubit.dart';
import 'package:focusplan/core/types/types_enum.dart';
import 'package:focusplan/core/views/welcome_screen.dart';
import 'package:focusplan/features/auth/presentation/cubit/login_cubit.dart';
import 'package:focusplan/features/home/view/home_page.dart' show MyHomePage;
import 'package:focusplan/features/projet/data/repositories/project_repository.dart';

import 'app_route.dart';
import 'core/auth/logic/cubit/auth_cubit.dart';
import 'core/services/theme_service.dart';
import 'core/widgets/custum_nav/cubit/navigation_cubit.dart';
import 'features/auth/presentation/views/login_screen.dart';
import 'features/auth/presentation/views/welcome_screen.dart';


const environment = String.fromEnvironment('ENV', defaultValue: 'dev');

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialiser le service et charger la préférence
  final themeService = ThemeService();
  final bool isDarkStored = await themeService.loadTheme();

  // 1. Initialisation de l'Observer avant tout
  Bloc.observer = AppBlocObserver();

  // 2. Fixer l'orientation
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // 3. Charger les variables d'environnement
  await dotenv.load(fileName: ".env.$environment");

  final projectRepository = ProjectRepository();

  runApp(MyApp(projectRepository: projectRepository,isDarkStored: isDarkStored,));
}

class MyApp extends StatelessWidget {
  final ProjectRepository projectRepository;
  final bool isDarkStored ;

  const MyApp({super.key, required this.projectRepository, required this.isDarkStored });

  @override
  Widget build(BuildContext context) {
    //final AuthCubit _auth = AuthCubit();

    // ÉTAPE A : Injecter les Repositories et Cubits au sommet de l'arbre
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: ThemeService()..loadTheme()),

        RepositoryProvider<ProjectRepository>.value(value: projectRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => ThemeCubit(
                context.read<ThemeService>(),
                isDarkStored
            ),
          ),
          BlocProvider(create: (_) => AuthCubit()..checkStatus()),
          BlocProvider<InternetCubit>(create: (_) => InternetCubit()),
          BlocProvider<LocaleCubit>(create: (_) => LocaleCubit()),
          BlocProvider(create: (context) => NavigationCubit()),
          BlocProvider<LoginCubit>(create: (context) => LoginCubit(context.read<AuthCubit>()),),



        ],
        // ÉTAPE B : Utiliser un sous-widget (AppView) pour obtenir un nouveau BuildContext
        child: const AppView(),
      ),
    );
  }
}

class AppView extends StatelessWidget {
  const AppView({super.key});
  Widget _handleRootNavigation() {
    if (environment.isNotEmpty) {
      return const MyHomePage(title: "FocusPlan");
    } else {
      return const WelcomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Ici, 'context' a accès aux Cubits définis dans MyApp
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return BlocBuilder<LocaleCubit, Locale>(

          builder: (context, localeState)  {

            return MaterialApp.router(
              title: 'FocusPlan',
              debugShowCheckedModeBanner: false,

              // --- CONFIGURATION LANGUE ---
              locale: localeState,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,

              // --- CONFIGURATION THÈME ---
              themeMode: state.isDark ? ThemeMode.dark : ThemeMode.light,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,

              // --- BUILDER POUR LE LISTENER INTERNET GLOBAL ---
              builder: (context, child) {
                return BlocListener<InternetCubit, InternetState>(
                  listenWhen: (previous, current) =>
                      previous.status != current.status,
                  listener: (context, state) {
                    (state.status == InternetStatus.connected) ?  ScaffoldMessenger.of(context).hideCurrentSnackBar():null;
                    _showCustomSnackBar(
                        context,
                        Colors.green,
                        false,
                        state
                    );
                  },
                  child: child!,
                );
              },
                // --- NAVIGATION & ROUTES ---
                //onGenerateRoute:AppRouter.home(),
               // routes: {'/home': (context)=>MyHomePage(title: 'title') } ,

                // --- ÉCRAN INITIAL DYNAMIQUE (Auth Flow) ---
              //     home: BlocBuilder<AuthCubit, AuthState>(
                //    builder: (context, authState) {
              //      return authState.when(
              //         initial: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
              //       firstTime: () => const WelcomePage(),
              //       unauthenticated: () => const LoginPage(),
              //       authenticated: () => const MyHomePage(title: 'title'),
                //     );
              //    },
              //  ),
              routerConfig: goRouter,


             //   initialRoute: ,
             //    onGenerateRoute: ,
             //  onGenerateInitialRoutes: ,

            );
          },
        );
      },
    );
  }

  void _showCustomSnackBar(
    BuildContext context,
    Color color,
    bool persistent,
      InternetState state
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text( state.status == InternetStatus.disconnected ? ( AppLocalizations.of(context)!.noInternet )  : ( AppLocalizations.of(context)!.connectionBack  )   ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        duration: persistent
            ? const Duration(days: 1)
            : const Duration(seconds: 3),
      ),
    );
  }
}
