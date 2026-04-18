import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/model.dart';
import 'package:hive_flutter/hive_flutter.dart';

ValueNotifier<List<Saveproduct>> savedNotifier = ValueNotifier([]);

Future<void> getAllProduct() async {
  final savedData = Hive.box<Saveproduct>('my_box');
  savedNotifier.value = savedData.values.toList();
}

Future<void> addProduct(Saveproduct saved) async {
  final savedData = Hive.box<Saveproduct>('my_box');
  savedData.add(saved);
}
