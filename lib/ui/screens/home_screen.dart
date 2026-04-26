import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_task1/core/di/service_locator.dart';
import 'package:test_task1/domain/access_policy.dart';
import 'package:test_task1/domain/capability.dart';
import 'package:test_task1/domain/user_profile.dart';
import 'package:test_task1/state/profile_cubit.dart';
import 'package:test_task1/state/profile_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final accessPolicy = getIt<AccessPolicy>();
    return Scaffold(
      appBar: AppBar(title: const Text('Capability Routing Prototype')),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state.isLoading || state.activeProfile == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final profile = state.activeProfile!;
          final sections = [
            _SectionEntry(
              title: 'Requests',
              path: '/requests',
              capability: Capability.canViewRequests,
            ),
            _SectionEntry(
              title: 'Support',
              path: '/support',
              capability: Capability.canOpenSupport,
            ),
            _SectionEntry(
              title: 'Advanced Search',
              path: '/advanced-search',
              capability: Capability.canUseAdvancedSearch,
            ),
            _SectionEntry(
              title: 'Organizer Team',
              path: '/organizer-team',
              capability: Capability.canManageOrganizerTeam,
            ),
          ];

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Test profile switcher',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              _ProfileSelector(
                profiles: state.profiles,
                activeProfile: profile,
                onChanged: (id) {
                  if (id != null) {
                    context.read<ProfileCubit>().selectProfile(id);
                  }
                },
              ),
              const SizedBox(height: 8),
              Text('Role: ${profile.role.label}'),
              Text('Plan: ${profile.plan.label}'),
              const Divider(height: 24),
              Text(
                'Protected sections',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              for (final section in sections)
                Card(
                  child: ListTile(
                    leading: Icon(
                      accessPolicy
                              .evaluate(
                                capability: section.capability,
                                profile: profile,
                              )
                              .isAllowed
                          ? Icons.lock_open_outlined
                          : Icons.lock_outline,
                    ),
                    title: Text(section.title),
                    subtitle: Text(section.capability.name),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.go(section.path),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ProfileSelector extends StatelessWidget {
  const _ProfileSelector({
    required this.profiles,
    required this.activeProfile,
    required this.onChanged,
  });

  final List<UserProfile> profiles;
  final UserProfile activeProfile;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: activeProfile.id,
      decoration: const InputDecoration(
        labelText: 'Active Profile',
        border: OutlineInputBorder(),
      ),
      items: profiles
          .map(
            (profile) => DropdownMenuItem<String>(
              value: profile.id,
              child: Text(profile.name),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}

class _SectionEntry {
  const _SectionEntry({
    required this.title,
    required this.path,
    required this.capability,
  });

  final String title;
  final String path;
  final Capability capability;
}
