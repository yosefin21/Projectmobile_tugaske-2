import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {

  group('Profile Page Test', () {

    testWidgets('App berhasil ditampilkan', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());

      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('Menampilkan data profil', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());

      expect(find.text("Yosefin Nita Bu'ulolo"), findsOneWidget);
      expect(find.text("Flutter Software Engineer"), findsOneWidget);
    });

    testWidgets('Form input dan tombol simpan tersedia', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());

      expect(find.byType(TextField), findsNWidgets(3));
      expect(find.text("Simpan"), findsOneWidget);
    });

    testWidgets('Input form bekerja dengan benar', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());

      // isi form
      await tester.enterText(find.byType(TextField).at(0), "Mahasiswi Informatika");
      await tester.enterText(find.byType(TextField).at(1), "Magang Flutter Developer");
      await tester.enterText(find.byType(TextField).at(2), "2018-2025");

      // klik tombol
      await tester.tap(find.text("Simpan"));
      await tester.pump();

      // cek hasil tampil
      expect(find.text("Mahasiswi Informatika"), findsOneWidget);
      expect(find.text("Magang Flutter Developer"), findsOneWidget);
      expect(find.text("2018-2025"), findsOneWidget);
    });

  });

}