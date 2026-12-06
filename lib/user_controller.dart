import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';

class Controller {
  final DatabaseReference _ref = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: 'https://mod13-57ac4-default-rtdb.firebaseio.com',
  ).ref('users');

  Stream<DatabaseEvent> StreamUsers() {
    return _ref.onValue;
  }

  Future<void> createUsers(String name, String description) async {
    await _ref.push().set({
      'name': name,
      'description': description,
      'createdAt': ServerValue.timestamp,
    });
  }
}
