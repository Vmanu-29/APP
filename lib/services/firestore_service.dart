import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/universidad.dart';

class FirestoreService {
  final CollectionReference _col = FirebaseFirestore.instance.collection(
    'universidades',
  );

  // Stream en tiempo real de la colección
  Stream<List<Universidad>> streamUniversidades() {
    return _col.snapshots().map((snap) {
      return snap.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Universidad.fromMap(data, doc.id);
      }).toList();
    });
  }

  Future<DocumentReference> crearUniversidad(Universidad u) {
    return _col.add(u.toMap());
  }

  Future<void> actualizarUniversidad(Universidad u) {
    return _col.doc(u.id).update(u.toMap());
  }

  Future<void> eliminarUniversidad(String id) {
    return _col.doc(id).delete();
  }
}
