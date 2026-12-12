import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein_structure/common/navigation/app_router.dart';
import 'package:protein_structure/common/network/dio_client.dart';
import 'package:protein_structure/common/settings/settings_storage.dart';
import 'package:protein_structure/common/theme/app_theme.dart';
import 'package:protein_structure/common/theme/locale_cubit.dart';
import 'package:protein_structure/common/theme/theme_cubit.dart';
import 'package:protein_structure/features/protein/data/api/protein_api.dart';
import 'package:protein_structure/features/protein/data/data_sources/local_protein_data_source.dart';
import 'package:protein_structure/features/protein/data/data_sources/network_protein_data_source.dart';
import 'package:protein_structure/features/protein/data/favorites_repository.dart';
import 'package:protein_structure/features/protein/data/protein_repository.dart';
import 'package:protein_structure/features/protein/domain/i_favorites_repository.dart';
import 'package:protein_structure/features/protein/domain/i_protein_repository.dart';
import 'package:protein_structure/features/protein/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:protein_structure/features/protein/presentation/bloc/list/protein_list_cubit.dart';
import 'package:protein_structure/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class App extends StatelessWidget {
  const App({
    super.key,
    required this.settings,
    this.locale,
  });

  final SettingsStorage settings;
  final Locale? locale;

  @override
  Widget build(BuildContext context) {
    final local = LocalProteinDataSource(SharedPreferencesAsync());
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<IProteinRepository>(
          create: (_) => ProteinRepository(
            NetworkProteinDataSource(
              ProteinApi(DioClient.create()),
            ),
            local,
          ),
        ),
        RepositoryProvider<IFavoritesRepository>(
          create: (_) => FavoritesRepository(local),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                ProteinListCubit(context.read<IProteinRepository>())..load(),
          ),
          BlocProvider(
            create: (context) =>
                FavoritesCubit(context.read<IFavoritesRepository>())..load(),
          ),
          BlocProvider(create: (_) => ThemeCubit(settings)),
          BlocProvider(create: (_) => LocaleCubit(settings, locale)),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return BlocBuilder<LocaleCubit, Locale>(
              builder: (context, currentLocale) {
                return MaterialApp.router(
                  routerConfig: AppRouter.router,
                  onGenerateTitle: (context) =>
                      AppLocalizations.of(context).appTitle,
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.light,
                  darkTheme: AppTheme.dark,
                  themeMode: themeMode,
                  locale: currentLocale,
                  localizationsDelegates: AppLocalizations.localizationsDelegates,
                  supportedLocales: AppLocalizations.supportedLocales,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
