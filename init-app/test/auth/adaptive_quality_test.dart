import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_template/app/theme/app_theme.dart';
import 'package:mobile_template/core/di/di.dart';
import 'package:mobile_template/core/services/locale_service.dart';
import 'package:mobile_template/core/services/savings_native_service.dart';
import 'package:mobile_template/core/services/session_service.dart';
import 'package:mobile_template/core/utils/validation_utils.dart';
import 'package:mobile_template/features/auth/presentation/widgets/auth_scroll_scaffold.dart';
import 'package:mobile_template/features/auth/presentation/widgets/login_hero_section.dart';
import 'package:mobile_template/features/profile/domain/dto/profile_dto.dart';
import 'package:mobile_template/features/profile/presentation/widgets/edit_profile_danger_zone.dart';
import 'package:mobile_template/features/profile/presentation/widgets/profile_header_card.dart';
import 'package:mobile_template/features/shell/presentation/pages/main_navigation.dart';
import 'package:mobile_template/generated/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/memory_secure_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    getIt.registerSingleton<LocaleService>(LocaleService(prefs));
    final session = await SessionService.create(MemorySecureStorage(), prefs);
    getIt.registerSingleton<SavingsNativeService>(
      SavingsNativeService(prefs, session),
    );
  });
  tearDown(() async => getIt.reset());

  test('password byte boundary agrees with the API', () {
    expect(ValidationUtils.validatePassword('я' * 36), isNull);
    expect(ValidationUtils.validatePassword('я' * 37), isNotNull);
    expect(ValidationUtils.validatePassword('a' * 73), isNotNull);
  });

  for (final language in ['ru', 'de', 'ar']) {
    for (final size in [
      const Size(320, 568),
      const Size(768, 1024),
      const Size(1280, 800),
    ]) {
      testWidgets('auth and profile $language at $size with large text', (
        tester,
      ) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.reset);
        final email = TextEditingController();
        addTearDown(email.dispose);
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.lightTheme,
            locale: Locale(language),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(2)),
              child: child!,
            ),
            home: Builder(
              builder: (context) => AuthScrollScaffold(
                hero: LoginHeroSection(
                  title: AppLocalizations.of(context)!.welcomeBack,
                  subtitle: AppLocalizations.of(context)!.loginSubtitle,
                  showProductStory: true,
                  action: OutlinedButton(
                    onPressed: () {},
                    child: Text(
                      AppLocalizations.of(context)!.downloadAndroidApp,
                    ),
                  ),
                ),
                form: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(key: const ValueKey('email'), controller: email),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () {},
                      child: const Text('Continue'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        if (find.byKey(const ValueKey('email')).evaluate().isEmpty) {
          await tester.scrollUntilVisible(
            find.byKey(const ValueKey('email')),
            150,
            scrollable: find.byType(Scrollable).first,
          );
        }
        await tester.ensureVisible(find.byKey(const ValueKey('email')));
        await tester.enterText(
          find.byKey(const ValueKey('email')),
          'test@example.test',
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(email.text, 'test@example.test');
        if (size.width == 768) {
          expect(
            tester.getSize(find.byKey(const ValueKey('email'))).width,
            greaterThan(350),
          );
        }
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.darkTheme,
            locale: Locale(language),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(2)),
              child: child!,
            ),
            home: Scaffold(
              body: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      ProfileHeaderCard(
                        profile: ProfileDto(
                          id: 1,
                          email: 'long-but-synthetic-address@example.test',
                          firstName: 'Очень длинное имя пользователя',
                          lastName: 'Фамилия',
                          createdAt: '2026-12-12',
                          updatedAt: '2026-12-12',
                        ),
                      ),
                      EditProfileDangerZone(onDelete: () {}),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }

  testWidgets('navigation resize preserves route, branch and entered text', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 800);
    addTearDown(tester.view.reset);
    final controller = TextEditingController();
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) =>
              MainNavigation(navigationShell: shell),
          branches: [
            for (final path in [
              '/home',
              '/history',
              '/habits',
              '/spent',
              '/forecast',
              '/profile',
            ])
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: path,
                    builder: (context, state) => Scaffold(
                      body: path == '/home'
                          ? TextField(
                              key: const ValueKey('draft'),
                              controller: controller,
                            )
                          : Center(child: Text(path)),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.lightTheme,
        locale: const Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('draft')),
      'draft survives resize',
    );
    for (final width in [320.0, 768.0, 1280.0, 551.0, 1440.0]) {
      tester.view.physicalSize = Size(width, 800);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(controller.text, 'draft survives resize');
      expect(router.routeInformationProvider.value.uri.path, '/home');
    }
    router.go('/history');
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(360, 800);
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.path, '/history');
    router.go('/home');
    await tester.pumpAndSettle();
    expect(controller.text, 'draft survives resize');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    router.dispose();
    controller.dispose();
  });
}
