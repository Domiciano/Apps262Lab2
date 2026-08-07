import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:icesi_beats/main.dart';
import 'package:icesi_beats/widgets/app_top_bar.dart';

/// Walks the whole lab flow end to end.
///
/// Useful both to verify the solution and to grade: if this test passes,
/// navigation and data passing are correctly solved.
void main() {
  Future<void> typeIn(WidgetTester tester, int index, String text) async {
    await tester.enterText(find.byType(TextField).at(index), text);
    await tester.pump();
  }

  /// Taps a button making sure it is inside the viewport first.
  /// On scrolling screens the bottom button may be off-screen.
  Future<void> tapOn(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets('full onboarding, bottom nav and profile editing', (
    tester,
  ) async {
    await tester.pumpWidget(const IcesiBeatsApp());

    // ── Login ────────────────────────────────────────────────────────────
    await typeIn(tester, 0, 'mzamudio@icesi.edu.co');
    await typeIn(tester, 1, 'loquesea');
    await tapOn(tester, find.text('Entrar'));

    // ── Step 1 ───────────────────────────────────────────────────────────
    expect(find.text('¿Cómo te llamas?'), findsOneWidget);
    await typeIn(tester, 0, 'María Alejandra Zamudio');
    await typeIn(tester, 1, 'alejandra.zamudio');
    await tapOn(tester, find.text('Continuar'));

    // ── Step 2 ───────────────────────────────────────────────────────────
    expect(find.text('¿Qué te mueve?'), findsOneWidget);
    await typeIn(tester, 0, 'Karol G');

    // THE POINT OF THE LAB: picking a mood triggers setState. If
    // LabeledTextField still created its controller inside build(), this text
    // would be wiped.
    await tester.tap(find.text('Chill'));
    await tester.pump();
    expect(
      find.text('Karol G'),
      findsOneWidget,
      reason: 'picking a mood must not clear the text field',
    );

    await tapOn(tester, find.text('Continuar'));

    // ── Step 3 ───────────────────────────────────────────────────────────
    expect(find.text('Tu primera playlist'), findsOneWidget);
    await typeIn(tester, 0, 'Mi mix de estudio');

    // The preview button also calls setState: same check.
    await tester.tap(find.text('Previsualizar'));
    await tester.pump();
    expect(find.text('Mi mix de estudio'), findsOneWidget);

    await tapOn(tester, find.text('Continuar'));

    // ── Summary ──────────────────────────────────────────────────────────
    expect(find.text('Así te vamos a conocer'), findsOneWidget);
    expect(find.text('mzamudio@icesi.edu.co'), findsOneWidget);
    expect(find.text('@alejandra.zamudio'), findsOneWidget);
    expect(find.text('Karol G'), findsOneWidget);

    await tapOn(tester, find.text('Empezar a escuchar'));

    // ── Main screen ──────────────────────────────────────────────────────
    expect(find.text('Hola, María'), findsOneWidget);

    // The top bar belongs to the Screen and shows the active tab's title.
    Finder topBarTitle(String text) => find.descendant(
          of: find.byType(AppTopBar),
          matching: find.text(text),
        );
    expect(topBarTitle('Inicio'), findsOneWidget);

    // pushNamedAndRemoveUntil wiped the onboarding: nowhere to go back to.
    final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
    expect(navigator.canPop(), isFalse);

    // ── Tabs ─────────────────────────────────────────────────────────────
    await tester.tap(find.text('Playlist').last);
    await tester.pumpAndSettle();
    expect(topBarTitle('Tu playlist'), findsOneWidget);
    expect(find.text('Inspirada en'), findsOneWidget);

    await tester.tap(find.text('Perfil').last);
    await tester.pumpAndSettle();
    expect(topBarTitle('Perfil'), findsOneWidget);
    expect(find.text('María Alejandra Zamudio'), findsOneWidget);

    // ── Edit profile: pop returning a value ──────────────────────────────
    await tapOn(tester, find.text('Editar perfil'));
    expect(find.text('Editar perfil'), findsOneWidget);

    await typeIn(tester, 0, 'Alejandra Z');
    await tapOn(tester, find.text('Guardar'));

    // Back on the main screen, on the profile tab, with the new name.
    expect(find.text('Alejandra Z'), findsOneWidget);

    // And the change is visible on the home tab too.
    await tester.tap(find.text('Inicio').last);
    await tester.pumpAndSettle();
    expect(find.text('Hola, Alejandra'), findsOneWidget);

    // ── Sign out ─────────────────────────────────────────────────────────
    await tester.tap(find.text('Perfil').last);
    await tester.pumpAndSettle();
    await tapOn(tester, find.text('Cerrar sesión'));

    // Back on the login, and the app is gone from the stack: no way back in.
    expect(find.text('Tu música, a tu manera'), findsOneWidget);
    expect(navigator.canPop(), isFalse);
  });

  testWidgets('the onboarding arrow moves between pages, not screens', (
    tester,
  ) async {
    await tester.pumpWidget(const IcesiBeatsApp());

    await typeIn(tester, 0, 'mzamudio@icesi.edu.co');
    await typeIn(tester, 1, 'loquesea');
    await tapOn(tester, find.text('Entrar'));

    await typeIn(tester, 0, 'María Alejandra Zamudio');
    await typeIn(tester, 1, 'alejandra.zamudio');
    await tapOn(tester, find.text('Continuar'));
    expect(find.text('¿Qué te mueve?'), findsOneWidget);

    // Going back from step 2 lands on step 1 WITHOUT leaving OnboardingScreen.
    await tapOn(tester, find.byIcon(Icons.arrow_back));
    expect(find.text('¿Cómo te llamas?'), findsOneWidget);

    // The login is still underneath, so the screen itself can still be popped.
    final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
    expect(navigator.canPop(), isTrue);

    // Going back again does leave the Screen and returns to the login.
    await tapOn(tester, find.byIcon(Icons.arrow_back));
    expect(find.text('Icesi Beats'), findsOneWidget);
    expect(navigator.canPop(), isFalse);
  });
}
