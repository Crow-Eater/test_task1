import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_task1/core/di/service_locator.dart';
import 'package:test_task1/domain/access_policy.dart';
import 'package:test_task1/domain/capability.dart';
import 'package:test_task1/domain/denial_reason.dart';
import 'package:test_task1/state/profile_cubit.dart';

class AccessDeniedScreen extends StatelessWidget {
  const AccessDeniedScreen({
    required this.capability,
    required this.returnTo,
    super.key,
  });

  final Capability? capability;
  final String? returnTo;

  @override
  Widget build(BuildContext context) {
    final profile = context.select((ProfileCubit cubit) => cubit.state.activeProfile);
    final accessPolicy = getIt<AccessPolicy>();
    final decision = capability != null && profile != null
        ? accessPolicy.evaluate(
            capability: capability!,
            profile: profile,
          )
        : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Access Denied')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              capability == null
                  ? 'Unknown feature'
                  : 'Feature: ${capability!.title}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              decision?.reason?.title ?? 'Access denied',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              decision?.reason?.description ??
                  'Unable to evaluate capability for this route.',
            ),
            const Spacer(),
            if (decision?.reason?.canUpgrade == true)
              FilledButton.icon(
                onPressed: () {
                  final target = Uri.encodeComponent(returnTo ?? '/');
                  final cap = capability == null ? '' : '&cap=${capability!.name}';
                  context.go('/upgrade?returnTo=$target$cap');
                },
                icon: const Icon(Icons.upgrade),
                label: Text(
                  decision?.reason?.type == DenialReasonType.roleRestricted
                      ? 'Open unlock flow'
                      : 'Go to Upgrade',
                ),
              ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () => context.go('/'),
              icon: const Icon(Icons.home_outlined),
              label: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
