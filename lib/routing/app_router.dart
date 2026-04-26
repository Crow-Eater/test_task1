import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:test_task1/domain/access_policy.dart';
import 'package:test_task1/domain/capability.dart';
import 'package:test_task1/routing/router_refresh_notifier.dart';
import 'package:test_task1/state/profile_cubit.dart';
import 'package:test_task1/ui/screens/access_denied_screen.dart';
import 'package:test_task1/ui/screens/feature_screen.dart';
import 'package:test_task1/ui/screens/home_screen.dart';
import 'package:test_task1/ui/screens/upgrade_screen.dart';

class AppRouter {
  AppRouter({
    required ProfileCubit profileCubit,
    required AccessPolicy accessPolicy,
  }) : _profileCubit = profileCubit,
       _accessPolicy = accessPolicy;

  final ProfileCubit _profileCubit;
  final AccessPolicy _accessPolicy;

  late final GoRouter router = GoRouter(
    refreshListenable: RouterRefreshNotifier(_profileCubit.stream),
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      _guardedRoute(
        path: '/requests',
        capability: Capability.canViewRequests,
        builder: (context, state) => const FeatureScreen(
          title: 'Requests',
          description: 'Simple protected page for incoming requests.',
        ),
      ),
      _guardedRoute(
        path: '/support',
        capability: Capability.canOpenSupport,
        builder: (context, state) => const FeatureScreen(
          title: 'Support',
          description: 'Simple protected page for support conversations.',
        ),
      ),
      _guardedRoute(
        path: '/advanced-search',
        capability: Capability.canUseAdvancedSearch,
        builder: (context, state) => const FeatureScreen(
          title: 'Advanced Search',
          description:
              'Simple protected page for advanced filters and search.',
        ),
      ),
      _guardedRoute(
        path: '/organizer-team',
        capability: Capability.canManageOrganizerTeam,
        builder: (context, state) => const FeatureScreen(
          title: 'Organizer Team',
          description: 'Simple protected page for organizer team management.',
        ),
      ),
      GoRoute(
        path: '/denied',
        builder: (context, state) {
          final capability = CapabilityX.tryParse(
            state.uri.queryParameters['cap'],
          );
          final returnTo = state.uri.queryParameters['returnTo'];
          return AccessDeniedScreen(
            capability: capability,
            returnTo: returnTo,
          );
        },
      ),
      GoRoute(
        path: '/upgrade',
        builder: (context, state) => UpgradeScreen(
          capability: CapabilityX.tryParse(state.uri.queryParameters['cap']),
          returnTo: state.uri.queryParameters['returnTo'],
        ),
      ),
    ],
  );

  GoRoute _guardedRoute({
    required String path,
    required Capability capability,
    required Widget Function(BuildContext context, GoRouterState state) builder,
  }) {
    return GoRoute(
      path: path,
      builder: builder,
      redirect: (context, state) {
        final profile = _profileCubit.state.activeProfile;
        if (profile == null) {
          return '/';
        }

        final decision = _accessPolicy.evaluate(
          capability: capability,
          profile: profile,
        );
        if (decision.isAllowed) {
          return null;
        }

        final encodedTarget = Uri.encodeComponent(state.uri.toString());
        return '/denied?cap=${capability.name}&returnTo=$encodedTarget';
      },
    );
  }
}
