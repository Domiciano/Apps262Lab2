import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:icesi_beats/main.dart';

/// Recorre el flujo completo de la práctica, de punta a punta.
///
/// Sirve para verificar la solución y para calificar: si este test pasa, la
/// navegación y el paso de datos están bien resueltos.
void main() {
  Future<void> escribir(WidgetTester tester, int indice, String texto) async {
    await tester.enterText(find.byType(TextField).at(indice), texto);
    await tester.pump();
  }

  /// Toca un botón asegurándose primero de que esté dentro del viewport.
  /// En pantallas que scrollean, el botón del fondo puede quedar fuera.
  Future<void> tocar(WidgetTester tester, Finder objetivo) async {
    await tester.ensureVisible(objetivo);
    await tester.pumpAndSettle();
    await tester.tap(objetivo);
    await tester.pumpAndSettle();
  }

  testWidgets('onboarding completo, bottom nav y edición de perfil', (
    tester,
  ) async {
    await tester.pumpWidget(const IcesiBeatsApp());

    // ── Login ────────────────────────────────────────────────────────────
    await escribir(tester, 0, 'mzamudio@icesi.edu.co');
    await escribir(tester, 1, 'loquesea');
    await tocar(tester, find.text('Entrar'));

    // ── Paso 1 ───────────────────────────────────────────────────────────
    expect(find.text('¿Cómo te llamas?'), findsOneWidget);
    await escribir(tester, 0, 'María Alejandra Zamudio');
    await escribir(tester, 1, 'alejandra.zamudio');
    await tocar(tester, find.text('Continuar'));

    // ── Paso 2 ───────────────────────────────────────────────────────────
    expect(find.text('¿Qué te mueve?'), findsOneWidget);
    await escribir(tester, 0, 'Karol G');

    // EL PUNTO DE LA PRÁCTICA: elegir un mood dispara setState. Si CampoTexto
    // siguiera creando su controller dentro de build(), este texto se borraría.
    await tester.tap(find.text('Chill'));
    await tester.pump();
    expect(
      find.text('Karol G'),
      findsOneWidget,
      reason: 'el mood no debe borrar lo que se escribió en el campo',
    );

    await tocar(tester, find.text('Continuar'));

    // ── Paso 3 ───────────────────────────────────────────────────────────
    expect(find.text('Tu primera playlist'), findsOneWidget);
    await escribir(tester, 0, 'Mi mix de estudio');

    // "Previsualizar" también hace setState: mismo chequeo.
    await tester.tap(find.text('Previsualizar'));
    await tester.pump();
    expect(find.text('Mi mix de estudio'), findsOneWidget);

    await tocar(tester, find.text('Continuar'));

    // ── Resumen ──────────────────────────────────────────────────────────
    expect(find.text('Así te vamos a conocer'), findsOneWidget);
    expect(find.text('mzamudio@icesi.edu.co'), findsOneWidget);
    expect(find.text('@alejandra.zamudio'), findsOneWidget);
    expect(find.text('Karol G'), findsOneWidget);

    await tocar(tester, find.text('Empezar a escuchar'));

    // ── Home ─────────────────────────────────────────────────────────────
    expect(find.text('Hola, María'), findsOneWidget);

    // pushNamedAndRemoveUntil borró el onboarding: no hay a dónde devolverse.
    final navegador = tester.state<NavigatorState>(find.byType(Navigator).first);
    expect(navegador.canPop(), isFalse);

    // ── Tabs ─────────────────────────────────────────────────────────────
    await tester.tap(find.text('Playlist').last);
    await tester.pumpAndSettle();
    expect(find.text('Tu playlist'), findsOneWidget);
    expect(find.text('Inspirada en'), findsOneWidget);

    await tester.tap(find.text('Perfil').last);
    await tester.pumpAndSettle();
    expect(find.text('María Alejandra Zamudio'), findsOneWidget);

    // ── Editar perfil: pop devolviendo un valor ──────────────────────────
    await tocar(tester, find.text('Editar perfil'));
    expect(find.text('Editar perfil'), findsOneWidget);

    await escribir(tester, 0, 'Alejandra Z');
    await tocar(tester, find.text('Guardar'));

    // Volvimos a Home, en el tab de Perfil, con el nombre nuevo.
    expect(find.text('Alejandra Z'), findsOneWidget);

    // Y el cambio también se ve en el tab de Inicio.
    await tester.tap(find.text('Inicio').last);
    await tester.pumpAndSettle();
    expect(find.text('Hola, Alejandra'), findsOneWidget);
  });
}
