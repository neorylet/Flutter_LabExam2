import 'package:cloud_firestore/cloud_firestore.dart';

class CRUDService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Add a new task
  Future<void> addTask(String task) async {
    await _firestore.collection('tasks').add({
      'task': task,
      'createdAt': FieldValue.serverTimestamp(),
    });
    print('Task added: $task');
  }

  // Get all tasks as a stream
  Stream<QuerySnapshot> getTasks() {
    return _firestore
        .collection('tasks')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // Update an existing task
  Future<void> updateTask(String docId, String updatedTask) async {
    await _firestore.collection('tasks').doc(docId).update({
      'task': updatedTask,
    });
  }

  // Delete a task
  Future<void> deleteTask(String docId) async {
    await _firestore.collection('tasks').doc(docId).delete();
  }
}
