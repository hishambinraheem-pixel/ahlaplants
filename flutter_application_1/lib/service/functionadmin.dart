import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/model.dart';
import 'package:hive_flutter/hive_flutter.dart';

ValueNotifier<List<Person>> detailsnotifier = ValueNotifier([]);

Future<void> getalldetails() async {
  final saveddetails = Hive.box<Person>("personBox");
  detailsnotifier.value = saveddetails.values.toList();
}

Future<void> addPerson(Person saved) async {
  final saveddetails = Hive.box<Person>("personBox");

  saveddetails.add(saved);
}

Future<void> updatePerson(Person saved, int index) async {
  final saveddetails = Hive.box<Person>("personBox");
  saveddetails.putAt(index, saved);
}

Future<void> deletePerson(int index) async {
  final saveddetails = Hive.box<Person>("personBox");
  saveddetails.deleteAt(index);
}
