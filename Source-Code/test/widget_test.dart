import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('SpecialPro shows splash screen with logo and tagline', (tester) async {
    await tester.pumpWidget(const SpecialProApp());

    expect(find.text('SpecialPro'), findsOneWidget);
    expect(find.text('Every child deserves the right support'), findsOneWidget);
  });

  testWidgets('SpecialPro renders responsive navigation and home screen', (tester) async {
    await tester.pumpWidget(const SpecialProApp(skipIntro: true));

    expect(find.text('SpecialPro'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Routines'), findsOneWidget);
    expect(find.text('Resources'), findsOneWidget);
    expect(find.text('Schedule'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('SpecialPro switches tabs on navigation tap', (tester) async {
    await tester.pumpWidget(const SpecialProApp(skipIntro: true));

    await tester.tap(find.text('Routines'));
    await tester.pumpAndSettle();
    expect(find.text('Daily Routines'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
  });

  testWidgets('SpecialPro shows NavigationRail on tablet width', (tester) async {
    tester.view.physicalSize = const Size(800, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SpecialProApp(skipIntro: true));
    expect(find.byType(NavigationRail), findsOneWidget);
  });
}
