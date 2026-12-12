import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:protein_structure/common/layout/adaptive_shell.dart';
import 'package:protein_structure/common/widgets/app_scaffold.dart';
import 'package:protein_structure/features/protein/presentation/view/favorites_screen.dart';
import 'package:protein_structure/features/protein/presentation/view/protein_detail_screen.dart';
import 'package:protein_structure/features/protein/presentation/view/protein_home_screen.dart';
import 'package:protein_structure/l10n/app_localizations.dart';

abstract final class AppRoutes {
  static const String list = '/';
  static const String favorites = '/favorites';
  static String detail(String id) => '/protein/$id';
}

abstract final class AppRouter {
  static const Duration _transition = Duration(milliseconds: 300);

  static final GoRouter router = _create();

  static GoRouter _create() {
    GoRouter.optionURLReflectsImperativeAPIs = true;

    return GoRouter(
      initialLocation: AppRoutes.list,
      routes: [
        ShellRoute(
          builder: (context, state, child) => AdaptiveShell(child: child),
          routes: [
            GoRoute(
              path: AppRoutes.list,
              pageBuilder: (context, state) =>
                  _page(state, const ProteinHomeScreen()),
              routes: [
                GoRoute(
                  path: 'favorites',
                  pageBuilder: (context, state) =>
                      _page(state, const FavoritesScreen()),
                ),
                GoRoute(
                  path: 'protein/:id',
                  pageBuilder: (context, state) {
                    final id = state.pathParameters['id'];
                    return _page(
                      state,
                      id == null || id.isEmpty
                          ? const _NotFoundScreen()
                          : ProteinDetailScreen(
                              key: ValueKey(id.toUpperCase()),
                              id: id,
                            ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) => const _NotFoundScreen(),
    );
  }

  static Page<void> _page(GoRouterState state, Widget child) {
    return CustomTransitionPage(
      key: state.pageKey,
      transitionDuration: _transition,
      reverseTransitionDuration: _transition,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = animation.drive(CurveTween(curve: Curves.easeOutCubic));
        return SlideTransition(
          position: Tween(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(curved),
          child: SlideTransition(
            position: Tween(
              begin: Offset.zero,
              end: const Offset(-0.3, 0),
            ).animate(secondaryAnimation),
            child: FadeTransition(opacity: curved, child: child),
          ),
        );
      },
    );
  }
}

class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Center(
        child: Text(
          AppLocalizations.of(context).pageNotFound,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
