enum DenialReasonType {
  capabilityDisabled,
  requiresProPlan,
  roleRestricted,
}

class DenialReason {
  const DenialReason({
    required this.type,
    required this.title,
    required this.description,
  });

  final DenialReasonType type;
  final String title;
  final String description;

  bool get canUpgrade =>
      type == DenialReasonType.requiresProPlan ||
      type == DenialReasonType.roleRestricted;
}
