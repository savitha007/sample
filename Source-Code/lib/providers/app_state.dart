import 'package:material_ui/material_ui.dart';

import '../models/appointment_item.dart';
import '../models/child_profile.dart';
import '../models/resource_item.dart';
import '../models/routine_item.dart';
import '../services/sample_data_service.dart';

enum UserRole {
  parent('Parent'),
  caregiver('Caregiver'),
  therapist('Therapist');

  const UserRole(this.label);
  final String label;
}

class AppState extends ChangeNotifier {
  int _selectedIndex = 0;
  ThemeMode _themeMode = ThemeMode.system;
  UserRole _selectedRole = UserRole.parent;

  final ChildProfile childProfile = SampleDataService.childProfile;
  final List<AppointmentItem> appointments = SampleDataService.appointments();
  late final List<RoutineItem> _routines = SampleDataService.initialRoutines();
  late final List<ResourceItem> _resources = SampleDataService.initialResources();

  int get selectedIndex => _selectedIndex;
  ThemeMode get themeMode => _themeMode;
  UserRole get selectedRole => _selectedRole;
  List<RoutineItem> get routines => List.unmodifiable(_routines);
  List<ResourceItem> get resources => List.unmodifiable(_resources);

  int get completedRoutinesCount => _routines.where((item) => item.isCompleted).length;
  int get savedResourcesCount => _resources.where((item) => item.isSaved).length;

  double get routineProgress =>
      _routines.isEmpty ? 0 : completedRoutinesCount / _routines.length;

  void selectTab(int index) {
    if (_selectedIndex == index) return;
    _selectedIndex = index;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void setUserRole(UserRole role) {
    if (_selectedRole == role) return;
    _selectedRole = role;
    notifyListeners();
  }

  void toggleRoutine(String id) {
    final index = _routines.indexWhere((item) => item.id == id);
    if (index == -1) return;
    final current = _routines[index];
    _routines[index] = current.copyWith(isCompleted: !current.isCompleted);
    notifyListeners();
  }

  void toggleSavedResource(String id) {
    final index = _resources.indexWhere((item) => item.id == id);
    if (index == -1) return;
    final current = _resources[index];
    _resources[index] = current.copyWith(isSaved: !current.isSaved);
    notifyListeners();
  }
}
