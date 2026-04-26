abstract class ProfileRepository {
  Future<String?> readSelectedProfileId();

  Future<void> writeSelectedProfileId(String profileId);
}
