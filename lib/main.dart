import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'provider/medicine_provider.dart';
import 'screens/home_screen.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<MedicineProvider>(
      create: (_) => MedicineProvider()..loadMedicines(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: Colors.teal, 
        ),
        home: HomeScreen(),
      ),
    );
  }
}

