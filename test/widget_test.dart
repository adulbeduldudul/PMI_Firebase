import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trial_firebase/notification_detail_screen.dart';

void main() {
  testWidgets('notification detail renders title and payload', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: NotificationDetailScreen(data: {
        'title': 'Pengumuman',
        'body': 'Materi baru tersedia',
        'kategori': 'kelas',
      }),
    ));

    expect(find.text('Pengumuman'), findsOneWidget);
    expect(find.text('Materi baru tersedia'), findsOneWidget);
    expect(find.text('kategori'), findsOneWidget);
    expect(find.text('kelas'), findsOneWidget);
  });
}
