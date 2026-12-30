import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'providers/app_state.dart';
import 'screens/appointments_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/resources_screen.dart';
import 'screens/routines_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/responsive_scaffold.dart';

enum _AppFlow { splash, onboarding, home }

class SpecialProApp extends StatefulWidget {
  const SpecialProApp({super.key, this.skipIntro = false});

  final bool skipIntro;

  @override
  State<SpecialProApp> createState() => _SpecialProAppState();
}

class _SpecialProAppState extends State<SpecialProApp> {
  final AppState _state = AppState();
  late _AppFlow _flow = widget.skipIntro ? _AppFlow.home : _AppFlow.splash;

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

        final Widget home = switch (_flow) {
          _AppFlow.splash => SplashScreen(
              onFinished: () => setState(() => _flow = _AppFlow.onboarding),
            ),
          _AppFlow.onboarding => OnboardingScreen(
              onComplete: () => setState(() => _flow = _AppFlow.home),
            ),
          _AppFlow.home => ResponsiveScaffold(
              selectedIndex: _state.selectedIndex,
              onDestinationSelected: _state.selectTab,
              body: IndexedStack(
                index: _state.selectedIndex,
                children: screens,
              ),
            ),
        };

        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _state.themeMode,
          home: home,
        );
      },
    );
  }
}
