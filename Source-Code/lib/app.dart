import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'providers/app_state.dart';
import 'screens/appointments_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/resources_screen.dart';
import 'screens/routines_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/responsive_scaffold.dart';

class SpecialProApp extends StatefulWidget {
  const SpecialProApp({super.key});

  @override
  State<SpecialProApp> createState() => _SpecialProAppState();
}

class _SpecialProAppState extends State<SpecialProApp> {
  final AppState _state = AppState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        final screens = <Widget>[
          HomeScreen(state: _state),
          RoutinesScreen(state: _state),
          ResourcesScreen(state: _state),
          AppointmentsScreen(state: _state),
          ProfileScreen(state: _state),
        ];

        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _state.themeMode,
          home: ResponsiveScaffold(
            selectedIndex: _state.selectedIndex,
            onDestinationSelected: _state.selectTab,
            body: IndexedStack(
              index: _state.selectedIndex,
              children: screens,
            ),
          ),
        );
      },
    );
  }
}
