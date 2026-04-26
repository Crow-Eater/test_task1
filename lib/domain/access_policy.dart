import 'package:test_task1/domain/access_decision.dart';
import 'package:test_task1/domain/capability.dart';
import 'package:test_task1/domain/denial_reason.dart';
import 'package:test_task1/domain/user_profile.dart';

class AccessPolicy {
  final Map<Capability, CapabilityRule> _rules = {
    Capability.canViewRequests: const CapabilityRule(),
    Capability.canOpenSupport: const CapabilityRule(),
    Capability.canUseAdvancedSearch: const CapabilityRule(
      requiredPlan: AccessPlan.pro,
    ),
    Capability.canManageOrganizerTeam: const CapabilityRule(
      requiredPlan: AccessPlan.pro,
      requiredRole: UserRole.organizer,
    ),
  };

  AccessDecision evaluate({
    required Capability capability,
    required UserProfile profile,
  }) {
    final rule = _rules[capability];
    if (rule == null) {
      return const AccessDecision.deny(
        DenialReason(
          type: DenialReasonType.capabilityDisabled,
          title: 'Feature is unavailable',
          description: 'Capability rule is not configured.',
        ),
      );
    }

    if (!profile.capabilities.contains(capability)) {
      final requiredPlan = rule.requiredPlan;
      if (requiredPlan != null && profile.plan.rank < requiredPlan.rank) {
        return AccessDecision.deny(
          DenialReason(
            type: DenialReasonType.requiresProPlan,
            title: 'Upgrade required',
            description:
                'Your current plan does not include this feature. '
                'Upgrade to Pro to unlock it.',
          ),
        );
      }

      final requiredRole = rule.requiredRole;
      if (requiredRole != null && profile.role != requiredRole) {
        return AccessDecision.deny(
          DenialReason(
            type: DenialReasonType.roleRestricted,
            title: 'Role restricted',
            description:
                'This feature is available only for the ${requiredRole.label} role.',
          ),
        );
      }

      return const AccessDecision.deny(
        DenialReason(
          type: DenialReasonType.capabilityDisabled,
          title: 'Access denied',
          description: 'Your profile does not have this capability enabled.',
        ),
      );
    }

    return const AccessDecision.allow();
  }
}

class CapabilityRule {
  const CapabilityRule({
    this.requiredPlan,
    this.requiredRole,
  });

  final AccessPlan? requiredPlan;
  final UserRole? requiredRole;
}
