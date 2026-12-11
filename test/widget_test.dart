import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:business_cards_app/main.dart';

void main() {
  testWidgets('home shows card designs and the directory remains available', (
    tester,
  ) async {
    await tester.pumpWidget(const CardfolioApp());

    expect(find.text('cardfolio'), findsOneWidget);
    expect(find.text('Choose your\ncard design.'), findsOneWidget);
    expect(find.text('The Minimalist'), findsOneWidget);

    await tester.tap(find.text('Cards'));
    await tester.pumpAndSettle();
    expect(find.text('Maya Chen'), findsOneWidget);
    expect(find.text('Good people\nknow good people.'), findsOneWidget);
  });

  testWidgets('search and category filters update the directory', (
    tester,
  ) async {
    await tester.pumpWidget(const CardfolioApp());

    await tester.tap(find.text('Cards'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Northstar');
    await tester.pumpAndSettle();
    expect(find.text('Jonah Williams'), findsOneWidget);
    expect(find.text('Maya Chen'), findsNothing);

    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Tech'));
    await tester.pumpAndSettle();
    expect(find.text('Jonah Williams'), findsOneWidget);
    expect(find.text('Maya Chen'), findsNothing);
  });

  testWidgets('saved cards and profile reflect local state', (tester) async {
    await tester.pumpWidget(const CardfolioApp());

    await tester.tap(find.text('Cards'));
    await tester.pumpAndSettle();
    final jonahSaveButton = find.byKey(const Key('favorite-jonah'));
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -450));
    await tester.pumpAndSettle();
    await tester.tap(jonahSaveButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Maya Chen'), findsOneWidget);
    expect(find.text('Jonah Williams'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Make a good\nfirst impression.'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(
      find.byKey(const Key('profile-card-design-minimal')),
      findsOneWidget,
    );
  });

  testWidgets('home design selection applies the chosen profile card style', (
    tester,
  ) async {
    await tester.pumpWidget(const CardfolioApp());

    expect(find.text('The Minimalist'), findsOneWidget);

    final midnightButton = find.byKey(const Key('select-design-midnight'));
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
    await tester.pumpAndSettle();
    await tester.ensureVisible(midnightButton);
    await tester.pumpAndSettle();
    await tester.tap(midnightButton);
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('selected-design-midnight')), findsOneWidget);
    expect(find.byKey(const Key('selected-design-minimal')), findsNothing);
    expect(find.text('Midnight Modern'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const Key('profile-card-design-midnight')),
      findsOneWidget,
    );
    expect(find.text('Current design: Midnight Modern'), findsOneWidget);
  });

  testWidgets('expanded collection includes and applies a new card design', (
    tester,
  ) async {
    await tester.pumpWidget(const CardfolioApp());

    expect(find.text('28 DESIGNS'), findsOneWidget);
    final retroWaveButton = find.byKey(const Key('select-design-retro-wave'));
    await tester.scrollUntilVisible(
      retroWaveButton,
      400,
      scrollable: find.descendant(
        of: find.byType(CustomScrollView),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(retroWaveButton);
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('selected-design-retro-wave')), findsOneWidget);
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const Key('profile-card-design-retro-wave')),
      findsOneWidget,
    );
  });
}
