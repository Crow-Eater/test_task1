enum Capability {
  canViewRequests,
  canOpenSupport,
  canUseAdvancedSearch,
  canManageOrganizerTeam,
}

extension CapabilityX on Capability {
  String get title => switch (this) {
        Capability.canViewRequests => 'Requests',
        Capability.canOpenSupport => 'Support',
        Capability.canUseAdvancedSearch => 'Advanced Search',
        Capability.canManageOrganizerTeam => 'Organizer Team',
      };

  static Capability? tryParse(String? raw) {
    if (raw == null) {
      return null;
    }

    for (final capability in Capability.values) {
      if (capability.name == raw) {
        return capability;
      }
    }

    return null;
  }
}
