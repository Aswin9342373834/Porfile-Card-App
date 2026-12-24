import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile_card_app/data/profile_data.dart';
import 'package:profile_card_app/main.dart';
import 'package:profile_card_app/screens/profile_screen.dart';
import 'package:profile_card_app/theme/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  testWidgets('renders complete profile card details and skills', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProfileCardApp());

    expect(find.text(ProfileData.current.name), findsOneWidget);
    expect(find.text(ProfileData.current.role), findsOneWidget);
    expect(find.text(ProfileData.current.bio), findsOneWidget);

    for (final skill in ProfileData.current.skills) {
      expect(find.text(skill), findsOneWidget);
    }

    expect(find.text('Email Me'), findsOneWidget);
    expect(find.text('LinkedIn'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets(
    'renders without overflow in portrait, landscape, and large font',
    (WidgetTester tester) async {
      addTearDown(() => tester.view.resetPhysicalSize());
      addTearDown(() => tester.view.resetDevicePixelRatio());

      tester.view.devicePixelRatio = 1.0;

      // Portrait phone size with 2.0x text scale.
      tester.view.physicalSize = const Size(390, 844);
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(2.0)),
            child: ProfileScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // Landscape phone size with 2.0x text scale.
      tester.view.physicalSize = const Size(844, 390);
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(2.0)),
            child: ProfileScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'invokes mailto and LinkedIn URI launchers and handles failures',
    (WidgetTester tester) async {
      final launchedUris = <Uri>[];
      final launchModes = <LaunchMode>[];

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: ProfileScreen(
            launchHandler:
                (
                  Uri uri, {
                  LaunchMode mode = LaunchMode.platformDefault,
                }) async {
                  launchedUris.add(uri);
                  launchModes.add(mode);
                  return true;
                },
          ),
        ),
      );

      await tester.tap(find.text('Email Me'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('LinkedIn'));
      await tester.pumpAndSettle();

      expect(launchedUris.length, 2);
      expect(launchedUris[0].scheme, 'mailto');
      expect(launchedUris[0].path, ProfileData.current.email);
      expect(
        launchedUris[0].query,
        'subject=${Uri.encodeComponent(ProfileData.current.emailSubject)}',
      );
      expect(launchedUris[0].query, isNot(contains('+')));
      expect(
        launchedUris[0].toString(),
        'mailto:${ProfileData.current.email}'
        '?subject=Hello%20M.%20Aswin%20Muthaiya',
      );
      expect(launchedUris[1].toString(), ProfileData.current.linkedInUrl);
      expect(launchModes[1], LaunchMode.externalApplication);

      // Verify failure shows SnackBar rather than failing silently.
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: ProfileScreen(
            launchHandler:
                (
                  Uri uri, {
                  LaunchMode mode = LaunchMode.platformDefault,
                }) async {
                  return false;
                },
          ),
        ),
      );

      await tester.tap(find.text('Email Me'));
      await tester.pumpAndSettle();
      expect(find.byType(SnackBar), findsOneWidget);
      expect(
        find.text('No email app found to open ${ProfileData.current.email}.'),
        findsOneWidget,
      );
    },
  );
}
