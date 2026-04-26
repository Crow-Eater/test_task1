import 'package:test_task1/domain/user_profile.dart';

class ProfileState {
  const ProfileState({
    required this.profiles,
    required this.activeProfile,
    required this.isLoading,
  });

  factory ProfileState.initial() => const ProfileState(
    profiles: kTestProfiles,
    activeProfile: null,
    isLoading: true,
  );

  final List<UserProfile> profiles;
  final UserProfile? activeProfile;
  final bool isLoading;

  ProfileState copyWith({
    List<UserProfile>? profiles,
    UserProfile? activeProfile,
    bool? isLoading,
  }) {
    return ProfileState(
      profiles: profiles ?? this.profiles,
      activeProfile: activeProfile ?? this.activeProfile,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
