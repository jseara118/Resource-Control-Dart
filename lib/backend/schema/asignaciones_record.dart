import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AsignacionesRecord extends FirestoreRecord {
  AsignacionesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "recursoRef" field.
  DocumentReference? _recursoRef;
  DocumentReference? get recursoRef => _recursoRef;
  bool hasRecursoRef() => _recursoRef != null;

  // "proyectoRef" field.
  DocumentReference? _proyectoRef;
  DocumentReference? get proyectoRef => _proyectoRef;
  bool hasProyectoRef() => _proyectoRef != null;

  // "porcentaje" field.
  int? _porcentaje;
  int get porcentaje => _porcentaje ?? 0;
  bool hasPorcentaje() => _porcentaje != null;

  // "fechacreacion" field.
  DateTime? _fechacreacion;
  DateTime? get fechacreacion => _fechacreacion;
  bool hasFechacreacion() => _fechacreacion != null;

  // "esActivo" field.
  bool? _esActivo;
  bool get esActivo => _esActivo ?? false;
  bool hasEsActivo() => _esActivo != null;

  void _initializeFields() {
    _recursoRef = snapshotData['recursoRef'] as DocumentReference?;
    _proyectoRef = snapshotData['proyectoRef'] as DocumentReference?;
    _porcentaje = castToType<int>(snapshotData['porcentaje']);
    _fechacreacion = snapshotData['fechacreacion'] as DateTime?;
    _esActivo = snapshotData['esActivo'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Asignaciones');

  static Stream<AsignacionesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AsignacionesRecord.fromSnapshot(s));

  static Future<AsignacionesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AsignacionesRecord.fromSnapshot(s));

  static AsignacionesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AsignacionesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AsignacionesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AsignacionesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AsignacionesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AsignacionesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAsignacionesRecordData({
  DocumentReference? recursoRef,
  DocumentReference? proyectoRef,
  int? porcentaje,
  DateTime? fechacreacion,
  bool? esActivo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'recursoRef': recursoRef,
      'proyectoRef': proyectoRef,
      'porcentaje': porcentaje,
      'fechacreacion': fechacreacion,
      'esActivo': esActivo,
    }.withoutNulls,
  );

  return firestoreData;
}

class AsignacionesRecordDocumentEquality
    implements Equality<AsignacionesRecord> {
  const AsignacionesRecordDocumentEquality();

  @override
  bool equals(AsignacionesRecord? e1, AsignacionesRecord? e2) {
    return e1?.recursoRef == e2?.recursoRef &&
        e1?.proyectoRef == e2?.proyectoRef &&
        e1?.porcentaje == e2?.porcentaje &&
        e1?.fechacreacion == e2?.fechacreacion &&
        e1?.esActivo == e2?.esActivo;
  }

  @override
  int hash(AsignacionesRecord? e) => const ListEquality().hash([
        e?.recursoRef,
        e?.proyectoRef,
        e?.porcentaje,
        e?.fechacreacion,
        e?.esActivo
      ]);

  @override
  bool isValidKey(Object? o) => o is AsignacionesRecord;
}
