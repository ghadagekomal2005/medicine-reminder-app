// import 'package:flutter/material.dart';
// import 'package:medicine_reminder_app/model/medicine_model.dart';
// import 'package:medicine_reminder_app/provider/medicine_provider.dart';
// import 'package:provider/provider.dart';

// import '../services/notification_service.dart';

// class AddMedicineScreen extends StatefulWidget {
//   @override
//   _AddMedicineScreenState createState() => _AddMedicineScreenState();
// }

// class _AddMedicineScreenState extends State<AddMedicineScreen> {
//   final nameCtrl = TextEditingController();
//   final doseCtrl = TextEditingController();
//   TimeOfDay? time;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Add Medicine')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             TextField(controller: nameCtrl, decoration: InputDecoration(labelText: 'Medicine Name')),
//             TextField(controller: doseCtrl, decoration: InputDecoration(labelText: 'Dose')),
//             SizedBox(height: 10),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
//               child: Text(time == null ? 'Pick Time' : time!.format(context)),
//               onPressed: () async {
//                 time = await showTimePicker(context: context, initialTime: TimeOfDay.now());
//                 setState(() {});
//               },
//             ),
//             Spacer(),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
//               child: Text('Save'),
//               onPressed: () async {
//                 if (nameCtrl.text.isEmpty || doseCtrl.text.isEmpty || time == null) return;

                

//                 final now = DateTime.now();
//                 final scheduleTime = DateTime(
//                   now.year,
//                   now.month,
//                   now.day,
//                   time!.hour,
//                   time!.minute,
//                 );

                
//                 final med = Medicine(
//                   name: nameCtrl.text,
//                   dose: doseCtrl.text,
//                   time: '${time!.hour}:${time!.minute}',
//                 );

//                 await context.read<MedicineProvider>().addMedicine(med);

               
//                 final int notificationId =
//                     med.id ?? DateTime.now().millisecondsSinceEpoch.remainder(100000);

//                 await NotificationService.scheduleNotification(
//                   notificationId,      
//                   med.name,             
//                   scheduleTime,         
//                 );

//                 Navigator.pop(context);

//               },
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:medicine_reminder_app/model/medicine_model.dart';
import 'package:medicine_reminder_app/provider/medicine_provider.dart';
import 'package:medicine_reminder_app/services/notification_service.dart';
import 'package:provider/provider.dart';

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key});

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController doseCtrl = TextEditingController();
  TimeOfDay? time;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Medicine'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Medicine Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: doseCtrl,
              decoration: const InputDecoration(labelText: 'Dose'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              onPressed: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (picked != null) {
                  setState(() {
                    time = picked;
                  });
                }
              },
              child: Text(
                time == null ? 'Pick Time' : time!.format(context),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 45),
              ),
              onPressed: () async {
                if (nameCtrl.text.isEmpty ||
                    doseCtrl.text.isEmpty ||
                    time == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('❌ Please fill all fields'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                final now = DateTime.now();
                final scheduleTime = DateTime(
                  now.year,
                  now.month,
                  now.day,
                  time!.hour,
                  time!.minute,
                );

                final medicine = Medicine(
                  name: nameCtrl.text,
                  dose: doseCtrl.text,
                  time: '${time!.hour}:${time!.minute}',
                );

                await context
                    .read<MedicineProvider>()
                    .addMedicine(medicine);

                // ✅ SAFE notification ID
                final int notificationId =
                    DateTime.now().millisecondsSinceEpoch.remainder(100000);

                await NotificationService.scheduleNotification(
                  notificationId,
                  medicine.name,
                  scheduleTime,
                );

                if (mounted) {
                  Navigator.pop(context);
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}

