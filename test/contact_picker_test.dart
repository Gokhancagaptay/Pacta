import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:pacta/app/theme.dart';
import 'package:pacta/features/ledger/presentation/add_person_sheet.dart';
import 'package:pacta/features/ledger/presentation/contact_picker.dart';

import 'v2_screens_test.dart' show FakeRepo, app, phoneSize;

void main() {
  setUpAll(() async {
    PactaTheme.useGoogleFonts = false;
    await initializeDateFormatting('tr_TR');
  });

  group('cleanContactName', () {
    test('boşluklar sadeleşir, boş ad null olur', () {
      expect(cleanContactName('  Ayşe   Yılmaz \n'), 'Ayşe Yılmaz');
      expect(cleanContactName('   '), isNull);
      expect(cleanContactName(null), isNull);
    });

    test('80 karakterden uzun ad kısaltılır', () {
      final long = 'A' * 79 + ' Bbbbbb';
      expect(cleanContactName(long)!.length, lessThanOrEqualTo(80));
      expect(cleanContactName(long), 'A' * 79);
    });
  });

  Future<void> open(WidgetTester tester, ContactNamePicker picker) async {
    phoneSize(tester);
    await tester.pumpWidget(
      app(
        ProviderScope(
          overrides: [contactNamePickerProvider.overrideWithValue(picker)],
          child: const Scaffold(
            body: SingleChildScrollView(child: AddPersonSheet()),
          ),
        ),
        FakeRepo(),
      ),
    );
    await tester.pumpAndSettle();
  }

  TextField nameField(WidgetTester tester) =>
      tester.widget<TextField>(find.widgetWithText(TextField, 'Ad soyad'));

  testWidgets('rehberden seçilen ad özel defter adına yazılır', (tester) async {
    await open(tester, () async => 'Bakkal Hasan');
    await tester.ensureVisible(find.byTooltip('Rehberden seç'));
    await tester.tap(find.byTooltip('Rehberden seç'));
    await tester.pumpAndSettle();
    expect(nameField(tester).controller!.text, 'Bakkal Hasan');
  });

  testWidgets('seçim yapılmazsa alan değişmez', (tester) async {
    await open(tester, () async => null);
    await tester.enterText(
      find.widgetWithText(TextField, 'Ad soyad'),
      'Mevcut',
    );
    await tester.ensureVisible(find.byTooltip('Rehberden seç'));
    await tester.tap(find.byTooltip('Rehberden seç'));
    await tester.pumpAndSettle();
    expect(nameField(tester).controller!.text, 'Mevcut');
  });

  testWidgets('rehber açılamazsa alanın altında yazar', (tester) async {
    await open(tester, () async => throw PlatformException(code: 'x'));
    await tester.ensureVisible(find.byTooltip('Rehberden seç'));
    await tester.tap(find.byTooltip('Rehberden seç'));
    await tester.pumpAndSettle();
    expect(find.text('Rehber açılamadı.'), findsOneWidget);
  });
}
