import 'package:test_task1/domain/capability.dart';

enum UserRole { speaker, organizer }

extension UserRoleX on UserRole {
  String get label => switch (this) {
        UserRole.speaker => 'Speaker',
        UserRole.organizer => 'Organizer',
      };
}

enum AccessPlan { free, pro }

extension AccessPlanX on AccessPlan {
  String get label => switch (this) {
        AccessPlan.free => 'Free',
        AccessPlan.pro => 'Pro',
      };

  int get rank => switch (this) {
        AccessPlan.free => 0,
        AccessPlan.pro => 1,
      };
}

class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    required this.role,
    required this.plan,
    required this.capabilities,
  });

  final String id;
  final String name;
  final UserRole role;
  final AccessPlan plan;
  final Set<Capability> capabilities;
}

const List<UserProfile> kTestProfiles = [
  UserProfile(
    id: 'speaker_free',
    name: 'Speaker Free',
    role: UserRole.speaker,
    plan: AccessPlan.free,
    capabilities: {
      Capability.canViewRequests,
      Capability.canOpenSupport,
    },
  ),
  UserProfile(
    id: 'speaker_pro',
    name: 'Speaker Pro',
    role: UserRole.speaker,
    plan: AccessPlan.pro,
    capabilities: {
      Capability.canViewRequests,
      Capability.canOpenSupport,
      Capability.canUseAdvancedSearch,
    },
  ),
  UserProfile(
    id: 'organizer_pro',
    name: 'Organizer Pro',
    role: UserRole.organizer,
    plan: AccessPlan.pro,
    capabilities: {
      Capability.canViewRequests,
      Capability.canOpenSupport,
      Capability.canUseAdvancedSearch,
      Capability.canManageOrganizerTeam,
    },
  ),
];
