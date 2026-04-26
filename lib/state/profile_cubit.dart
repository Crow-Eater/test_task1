import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task1/data/profile_repository.dart';
import 'package:test_task1/domain/capability.dart';
import 'package:test_task1/domain/user_profile.dart';
import 'package:test_task1/state/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    required ProfileRepository repository,
  }) : _repository = repository,
       super(ProfileState.initial());

  final ProfileRepository _repository;

  Future<void> initialize() async {
    final storedId = await _repository.readSelectedProfileId();
    final active = _findProfileById(storedId) ?? kTestProfiles.first;

    emit(
      state.copyWith(
        activeProfile: active,
        isLoading: false,
      ),
    );
  }

  Future<void> selectProfile(String profileId) async {
    final nextProfile = _findProfileById(profileId);
    if (nextProfile == null) {
      return;
    }

    await _repository.writeSelectedProfileId(nextProfile.id);
    emit(state.copyWith(activeProfile: nextProfile));
  }

  UserProfile? findFirstProProfileForRole(UserRole role) {
    return state.profiles.firstWhere(
      (profile) => profile.role == role && profile.plan == AccessPlan.pro,
      orElse: () => state.profiles.firstWhere(
        (profile) => profile.plan == AccessPlan.pro,
      ),
    );
  }

  UserProfile? findFirstProfileWithCapability(Capability capability) {
    for (final profile in state.profiles) {
      if (profile.capabilities.contains(capability)) {
        return profile;
      }
    }
    return null;
  }

  UserProfile? _findProfileById(String? id) {
    if (id == null) {
      return null;
    }

    for (final profile in kTestProfiles) {
      if (profile.id == id) {
        return profile;
      }
    }

    return null;
  }
}
