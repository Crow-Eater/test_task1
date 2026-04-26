import 'package:test_task1/domain/denial_reason.dart';

class AccessDecision {
  const AccessDecision._({
    required this.isAllowed,
    this.reason,
  });

  const AccessDecision.allow() : this._(isAllowed: true);

  const AccessDecision.deny(DenialReason reason)
    : this._(isAllowed: false, reason: reason);

  final bool isAllowed;
  final DenialReason? reason;
}
