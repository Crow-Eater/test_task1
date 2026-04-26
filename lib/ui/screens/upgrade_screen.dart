import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_task1/domain/capability.dart';
import 'package:test_task1/state/profile_cubit.dart';

class UpgradeScreen extends StatelessWidget {
  const UpgradeScreen({
    required this.capability,
    required this.returnTo,
    super.key,
  });

  final Capability? capability;
  final String? returnTo;

  @override
  Widget build(BuildContext context) {
    final profile = context.select((ProfileCubit cubit) => cubit.state.activeProfile);
    final rawTarget = returnTo == null ? '/' : Uri.decodeComponent(returnTo!);

    return Scaffold(
      appBar: AppBar(title: const Text('Upgrade')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Upgrade flow',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Current profile: ${profile?.name ?? 'Unknown'}',
            ),
            const SizedBox(height: 8),
            const Text(
              'This is a demo upgrade page. No real payments involved.',
            ),
            if (capability != null) ...[
              const SizedBox(height: 8),
              Text('Target capability: ${capability!.title}'),
            ],
            const Spacer(),
            if (profile != null)
              FilledButton.icon(
                onPressed: () async {
                  final cubit = context.read<ProfileCubit>();
                  final targetProfile = capability == null
                      ? cubit.findFirstProProfileForRole(profile.role)
                      : cubit.findFirstProfileWithCapability(capability!);
                  if (targetProfile != null &&
                      targetProfile.id != profile.id) {
                    await cubit.selectProfile(targetProfile.id);
                  }
                  if (context.mounted) {
                    context.go(rawTarget);
                  }
                },
                icon: const Icon(Icons.auto_awesome),
                label: Text(
                  capability == null
                      ? 'Switch to Pro profile'
                      : 'Switch to profile with access',
                ),
              ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () => context.go('/'),
              icon: const Icon(Icons.home_outlined),
              label: const Text('Return to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
