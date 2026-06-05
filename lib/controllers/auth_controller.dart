import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/skill_model.dart';

class AuthController extends GetxController {
  final _storage = GetStorage();

  final userName = ''.obs;
  final userSkills = <SkillModel>[].obs;
  final isLoggedIn = false.obs;
  final locationPreference = 'Remote'.obs; // Default location preference

  @override
  void onInit() {
    super.onInit();
    // Restore persisted session
    userName.value = _storage.read('userName') ?? '';
    locationPreference.value = _storage.read('locationPreference') ?? 'Remote';
    final savedSkills = _storage.read<List>('userSkills');
    if (savedSkills != null && savedSkills.isNotEmpty) {
      userSkills.assignAll(
        savedSkills.map((s) => SkillModel.fromJson(Map<String, dynamic>.from(s as Map))).toList(),
      );
    }
    isLoggedIn.value = _storage.read('isLoggedIn') ?? false;
  }

  /// Mock login — sets the user session, persists to storage.
  void login(String name, List<SkillModel> skills, {String location = 'Remote'}) {
    userName.value = name.trim();
    userSkills.assignAll(skills);
    locationPreference.value = location;
    isLoggedIn.value = true;

    _storage.write('userName', userName.value);
    _storage.write('userSkills', skills.map((s) => s.toJson()).toList());
    _storage.write('locationPreference', location);
    _storage.write('isLoggedIn', true);
  }

  /// Clears the session and removes persisted data.
  void logout() {
    userName.value = '';
    userSkills.clear();
    locationPreference.value = 'Remote';
    isLoggedIn.value = false;

    _storage.remove('userName');
    _storage.remove('userSkills');
    _storage.remove('locationPreference');
    _storage.remove('isLoggedIn');
  }

  /// Update skills and persist to storage
  void updateSkills(List<SkillModel> skills) {
    userSkills.assignAll(skills);
    _storage.write('userSkills', skills.map((s) => s.toJson()).toList());
  }

  /// Update location preference
  void updateLocationPreference(String location) {
    locationPreference.value = location;
    _storage.write('locationPreference', location);
  }
}