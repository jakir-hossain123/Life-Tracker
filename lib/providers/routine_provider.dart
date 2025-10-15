import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:uuid/uuid.dart';
import '../widgets/routine_tile.dart';

class RoutineProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;


  List<Routine> _myRoutine = [];
  List<Routine> _sharedRoutine = [];

  List<Routine> get myRoutine => _myRoutine;
  List<Routine> get sharedRoutine => _sharedRoutine;

  Future<void> fetchMyRoutine() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    final snapshot = await _firestore.collection('routines').where('userId', isEqualTo: uid).get();
    _myRoutine = snapshot.docs.map((d) => Routine.fromMap(d.data())).toString() as List<Routine>;
    notifyListeners();
  }

  Future<void> fetchSharedRoutine() async {
    final snapshot = await _firestore.collection('routines').where(
        'shared', isEqualTo: true).get();
    _sharedRoutine =
    snapshot.docs.map((d) => Routine.fromMap(d.data())).toString() as List<
        Routine>;
    notifyListeners();
  }

  Future<void> addRoutine(String title, int minutes, bool shared) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    final newRoutine = Routine(
      id: const Uuid().v4(),
      userId: uid,
      title: title,
      date: DateTime.now(),
      shared: shared, minuteSpent: minutes,
    );
    await _firestore.collection('routines').doc(newRoutine.id).set(newRoutine.toMap());
    _myRoutine.add(newRoutine);
    notifyListeners();
  }

}