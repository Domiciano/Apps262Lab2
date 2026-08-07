@Tags(['screenshots'])
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:icesi_beats/main.dart';

const _fontsDir =
    '/Users/domicianorincon/flutter/bin/cache/artifacts/material_fonts/';

Future<void> _loadFonts() async {
  final roboto = FontLoader('Roboto');
  for (final name in [
    'Roboto-Regular.ttf',
    'Roboto-Medium.ttf',
    'Roboto-Bold.ttf',
    'Roboto-Black.ttf',
  ]) {
    final bytes = File('$_fontsDir$name').readAsBytesSync();
    roboto.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await roboto.load();

  final icons = FontLoader('MaterialIcons');
  final iconBytes =
      File('${_fontsDir}MaterialIcons-Regular.otf').readAsBytesSync();
  icons.addFont(Future.value(ByteData.sublistView(iconBytes)));
  await icons.load();
}

void main() {
  setUpAll(_loadFonts);

  Future<void> typeIn(WidgetTester tester, int index, String text) async {
    await tester.enterText(find.byType(TextField).at(index), text);
    await tester.pump();
  }

  Future<void> tapOn(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  Future<void> shot(WidgetTester tester, String name) async {
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('shots/$name.png'),
    );
  }

  testWidgets('captura todas las pantallas', (tester) async {
    tester.view.physicalSize = const Size(780, 1688);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const IcesiBeatsApp());
    await tester.pumpAndSettle();
    await shot(tester, '01-login');

    await typeIn(tester, 0, 'mzamudio@icesi.edu.co');
    await typeIn(tester, 1, 'unaclave');
    await tapOn(tester, find.text('Entrar'));
    await shot(tester, '02-paso1');

    await typeIn(tester, 0, 'María Alejandra Zamudio');
    await typeIn(tester, 1, 'alejandra.zamudio');
    await tapOn(tester, find.text('Continuar'));

    await typeIn(tester, 0, 'Karol G');
    await tester.tap(find.text('Chill'));
    await tester.pumpAndSettle();
    await shot(tester, '03-paso2');

    await tapOn(tester, find.text('Continuar'));
    await typeIn(tester, 0, 'Mi mix de estudio');
    await typeIn(tester, 1, 'https://picsum.photos/300');
    await tapOn(tester, find.text('Previsualizar'));
    await shot(tester, '04-paso3');

    await tapOn(tester, find.text('Continuar'));
    await shot(tester, '05-resumen');

    await tapOn(tester, find.text('Empezar a escuchar'));
    await shot(tester, '06-inicio');

    await tester.tap(find.text('Playlist').last);
    await tester.pumpAndSettle();
    await shot(tester, '07-playlist');

    await tester.tap(find.text('Perfil').last);
    await tester.pumpAndSettle();
    await shot(tester, '08-perfil');

    await tapOn(tester, find.text('Editar perfil'));
    await shot(tester, '09-editar-perfil');
  });
}
