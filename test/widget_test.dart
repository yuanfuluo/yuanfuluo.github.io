import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:yuanfuluo_site/data/portfolio_data.dart';
import 'package:yuanfuluo_site/main.dart';

void main() {
  testWidgets('renders profile details and every project', (tester) async {
    tester.view.physicalSize = const Size(1400, 4000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const PortfolioApp());

    expect(find.text(Profile.name), findsOneWidget);
    expect(find.text(Profile.alias), findsOneWidget);
    expect(find.text(Profile.location), findsOneWidget);

    // The address itself stays off the page; only the mailto action is exposed.
    expect(find.text(Profile.email), findsNothing);
    expect(find.text('Contact'), findsOneWidget);

    for (final project in projects) {
      expect(find.text(project.name), findsOneWidget);
      expect(find.text(project.summary), findsOneWidget);
      for (final framework in project.stack) {
        expect(find.text(framework), findsWidgets);
      }
    }
  });
}
