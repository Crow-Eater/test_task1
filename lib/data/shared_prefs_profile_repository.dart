import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_task1/data/profile_repository.dart';

class SharedPrefsProfileRepository implements ProfileRepository {
  SharedPrefsProfileRepository(this._preferences);

  static const _selectedProfileKey = 'selected_profile_id';

  final SharedPreferences _preferences;

  @override
  Future<String?> readSelectedProfileId() async {
    return _preferences.getString(_selectedProfileKey);
  }

  @override
  Future<void> writeSelectedProfileId(String profileId) async {
    await _preferences.setString(_selectedProfileKey, profileId);
  }
}
