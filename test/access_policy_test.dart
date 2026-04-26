import 'package:flutter_test/flutter_test.dart';
import 'package:test_task1/domain/access_policy.dart';
import 'package:test_task1/domain/capability.dart';
import 'package:test_task1/domain/denial_reason.dart';
import 'package:test_task1/domain/user_profile.dart';

void main() {
  group('AccessPolicy', () {
    test('denies advanced search for Speaker Free with upgrade reason', () {
      final policy = AccessPolicy();
      final speakerFree = kTestProfiles.first;

      final decision = policy.evaluate(
        capability: Capability.canUseAdvancedSearch,
        profile: speakerFree,
      );

      expect(decision.isAllowed, isFalse);
      expect(
        decision.reason?.type,
        DenialReasonType.requiresProPlan,
      );
      expect(decision.reason?.canUpgrade, isTrue);
    });
  });
}
