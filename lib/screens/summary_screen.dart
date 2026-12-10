import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../l10n/app_localizations.dart';
import '../widgets/app_drawer.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final provider = Provider.of<AppProvider>(context);
    final bookedRooms = provider.rooms.where((r) => r.isBooked).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('#[005] | ${t.bookingSummary}'),
        actions: [
          IconButton(
            icon: Icon(provider.themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              provider.toggleTheme(provider.themeMode != ThemeMode.dark);
            },
            tooltip: t.darkMode,
          )
        ],
      ),
      drawer: const AppDrawer(),
      body: bookedRooms.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.bookmark_border, size: 80, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada ruang yang dipesan',
                    style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: bookedRooms.length,
              padding: const EdgeInsets.all(8.0),
              itemBuilder: (context, index) {
                final room = bookedRooms[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.orange,
                      child: Icon(Icons.room, color: Colors.white),
                    ),
                    title: Text(room.roomName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('${t.bookerName}: ${room.bookerName}'),
                        Text('${t.location}: ${room.latitude.toStringAsFixed(4)}, ${room.longitude.toStringAsFixed(4)}'),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.cancel, color: Colors.red),
                      tooltip: t.cancelBooking,
                      onPressed: () async {
                        await provider.cancelBooking(room.id);
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Reservasi berhasil dibatalkan')),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
