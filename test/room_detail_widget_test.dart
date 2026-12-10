import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:ujian_pemmob/providers/app_provider.dart';
import 'package:ujian_pemmob/screens/room_detail_screen.dart';
import 'package:ujian_pemmob/models/room_booking.dart';
import 'package:ujian_pemmob/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  testWidgets('RoomDetailScreen validates empty booker name and displays NIM title', (WidgetTester tester) async {
    final appProvider = AppProvider();
    appProvider.rooms = [
      RoomBooking(id: 1, roomName: 'Test Room 1', notes: 'Test Notes', isBooked: false)
    ];

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AppProvider>.value(value: appProvider),
        ],
        child: MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('id', '')],
          home: const RoomDetailScreen(roomId: 1),
        ),
      ),
    );

    // Verify AppBar contains NIM format #[005]
    expect(find.textContaining('#[005]'), findsOneWidget);

    // Find book button and tap without entering name
    final bookButtonFinder = find.byType(ElevatedButton).last;
    await tester.ensureVisible(bookButtonFinder);
    await tester.tap(bookButtonFinder);
    await tester.pump();

    // Verify validation error message appears ('Nama pemesan tidak boleh kosong')
    expect(find.text('Nama pemesan tidak boleh kosong'), findsOneWidget);
  });
}
