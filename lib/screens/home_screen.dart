import 'package:flutter/material.dart';
import 'package:medicine_reminder_app/provider/medicine_provider.dart';
import 'package:medicine_reminder_app/services/notification_service.dart';
import 'package:provider/provider.dart';

import 'add_medicine_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MedicineProvider>();

    return Scaffold(
     
      appBar: AppBar(
      title: const Text('Medicine Reminder'),
      backgroundColor: Colors.teal,
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_active),
          onPressed: () async {
            final testTime = DateTime.now().add(const Duration(seconds: 30));
            await NotificationService.scheduleNotification(99999, 'Test - Paracetamol', testTime);
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('30 sec wait !'), backgroundColor: Colors.green),
              );
            }
          },
        ),
      ],
    ),
      
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddMedicineScreen()),
          );
        },
      ),
      body: provider.medicines.isEmpty
          ? Center(child: Text('No medicines added'))
          : ListView.builder(
              itemCount: provider.medicines.length,
              itemBuilder: (_, i) {
                final med = provider.medicines[i];
                return ListTile(
                  title: Text(med.name),
                  subtitle: Text('${med.dose} • ${med.time}'),
                );
              },
            ),

            
    );
  }
}

