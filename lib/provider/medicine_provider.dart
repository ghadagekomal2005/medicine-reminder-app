import 'package:flutter/material.dart';
import 'package:medicine_reminder_app/db/medicine_db.dart';
import 'package:medicine_reminder_app/model/medicine_model.dart';



class MedicineProvider extends ChangeNotifier {
  final MedicineDB _db = MedicineDB();
  List<Medicine> medicines = [];

  Future<void> loadMedicines() async {
    medicines = await _db.fetchMedicines();
    notifyListeners();
  }

  Future<void> addMedicine(Medicine med) async {
    await _db.insertMedicine(med);
    await loadMedicines();
  }
}

