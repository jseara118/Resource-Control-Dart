import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProyectosRecord extends FirestoreRecord {
  ProyectosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "descripcionDeProyecto" field.
  String? _descripcionDeProyecto;
  String get descripcionDeProyecto => _descripcionDeProyecto ?? '';
  bool hasDescripcionDeProyecto() => _descripcionDeProyecto != null;

  // "statu" field.
  String? _statu;
  String get statu => _statu ?? '';
  bool hasStatu() => _statu != null;

  // "fechaDeInicio" field.
  DateTime? _fechaDeInicio;
  DateTime? get fechaDeInicio => _fechaDeInicio;
  bool hasFechaDeInicio() => _fechaDeInicio != null;

  // "fechaDeFinalizacin" field.
  DateTime? _fechaDeFinalizacin;
  DateTime? get fechaDeFinalizacin => _fechaDeFinalizacin;
  bool hasFechaDeFinalizacin() => _fechaDeFinalizacin != null;

  // "creadoPor" field.
  DocumentReference? _creadoPor;
  DocumentReference? get creadoPor => _creadoPor;
  bool hasCreadoPor() => _creadoPor != null;

  // "fechaDeCreacion" field.
  DateTime? _fechaDeCreacion;
  DateTime? get fechaDeCreacion => _fechaDeCreacion;
  bool hasFechaDeCreacion() => _fechaDeCreacion != null;

  // "fechaDeActualizacion" field.
  DateTime? _fechaDeActualizacion;
  DateTime? get fechaDeActualizacion => _fechaDeActualizacion;
  bool hasFechaDeActualizacion() => _fechaDeActualizacion != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _descripcionDeProyecto = snapshotData['descripcionDeProyecto'] as String?;
    _statu = snapshotData['statu'] as String?;
    _fechaDeInicio = snapshotData['fechaDeInicio'] as DateTime?;
    _fechaDeFinalizacin = snapshotData['fechaDeFinalizacin'] as DateTime?;
    _creadoPor = snapshotData['creadoPor'] as DocumentReference?;
    _fechaDeCreacion = snapshotData['fechaDeCreacion'] as DateTime?;
    _fechaDeActualizacion = snapshotData['fechaDeActualizacion'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('proyectos');

  static Stream<ProyectosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProyectosRecord.fromSnapshot(s));

  static Future<ProyectosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProyectosRecord.fromSnapshot(s));

  static ProyectosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProyectosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProyectosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProyectosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProyectosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProyectosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProyectosRecordData({
  String? nombre,
  String? descripcionDeProyecto,
  String? statu,
  DateTime? fechaDeInicio,
  DateTime? fechaDeFinalizacin,
  DocumentReference? creadoPor,
  DateTime? fechaDeCreacion,
  DateTime? fechaDeActualizacion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'descripcionDeProyecto': descripcionDeProyecto,
      'statu': statu,
      'fechaDeInicio': fechaDeInicio,
      'fechaDeFinalizacin': fechaDeFinalizacin,
      'creadoPor': creadoPor,
      'fechaDeCreacion': fechaDeCreacion,
      'fechaDeActualizacion': fechaDeActualizacion,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProyectosRecordDocumentEquality implements Equality<ProyectosRecord> {
  const ProyectosRecordDocumentEquality();

  @override
  bool equals(ProyectosRecord? e1, ProyectosRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.descripcionDeProyecto == e2?.descripcionDeProyecto &&
        e1?.statu == e2?.statu &&
        e1?.fechaDeInicio == e2?.fechaDeInicio &&
        e1?.fechaDeFinalizacin == e2?.fechaDeFinalizacin &&
        e1?.creadoPor == e2?.creadoPor &&
        e1?.fechaDeCreacion == e2?.fechaDeCreacion &&
        e1?.fechaDeActualizacion == e2?.fechaDeActualizacion;
  }

  @override
  int hash(ProyectosRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.descripcionDeProyecto,
        e?.statu,
        e?.fechaDeInicio,
        e?.fechaDeFinalizacin,
        e?.creadoPor,
        e?.fechaDeCreacion,
        e?.fechaDeActualizacion
      ]);

  @override
  bool isValidKey(Object? o) => o is ProyectosRecord;
}
