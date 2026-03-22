import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RecursosRecord extends FirestoreRecord {
  RecursosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "rol" field.
  String? _rol;
  String get rol => _rol ?? '';
  bool hasRol() => _rol != null;

  // "totalDeCapacidad" field.
  int? _totalDeCapacidad;
  int get totalDeCapacidad => _totalDeCapacidad ?? 0;
  bool hasTotalDeCapacidad() => _totalDeCapacidad != null;

  // "usoDeCapacidad" field.
  int? _usoDeCapacidad;
  int get usoDeCapacidad => _usoDeCapacidad ?? 0;
  bool hasUsoDeCapacidad() => _usoDeCapacidad != null;

  // "esActivo" field.
  bool? _esActivo;
  bool get esActivo => _esActivo ?? false;
  bool hasEsActivo() => _esActivo != null;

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

  // "recursoItemID" field.
  int? _recursoItemID;
  int get recursoItemID => _recursoItemID ?? 0;
  bool hasRecursoItemID() => _recursoItemID != null;

  // "estadoRecursos" field.
  String? _estadoRecursos;
  String get estadoRecursos => _estadoRecursos ?? '';
  bool hasEstadoRecursos() => _estadoRecursos != null;

  // "puesto" field.
  String? _puesto;
  String get puesto => _puesto ?? '';
  bool hasPuesto() => _puesto != null;

  // "capacidadTotal" field.
  int? _capacidadTotal;
  int get capacidadTotal => _capacidadTotal ?? 0;
  bool hasCapacidadTotal() => _capacidadTotal != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _rol = snapshotData['rol'] as String?;
    _totalDeCapacidad = castToType<int>(snapshotData['totalDeCapacidad']);
    _usoDeCapacidad = castToType<int>(snapshotData['usoDeCapacidad']);
    _esActivo = snapshotData['esActivo'] as bool?;
    _creadoPor = snapshotData['creadoPor'] as DocumentReference?;
    _fechaDeCreacion = snapshotData['fechaDeCreacion'] as DateTime?;
    _fechaDeActualizacion = snapshotData['fechaDeActualizacion'] as DateTime?;
    _recursoItemID = castToType<int>(snapshotData['recursoItemID']);
    _estadoRecursos = snapshotData['estadoRecursos'] as String?;
    _puesto = snapshotData['puesto'] as String?;
    _capacidadTotal = castToType<int>(snapshotData['capacidadTotal']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('recursos');

  static Stream<RecursosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RecursosRecord.fromSnapshot(s));

  static Future<RecursosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RecursosRecord.fromSnapshot(s));

  static RecursosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RecursosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RecursosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RecursosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RecursosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RecursosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRecursosRecordData({
  String? nombre,
  String? rol,
  int? totalDeCapacidad,
  int? usoDeCapacidad,
  bool? esActivo,
  DocumentReference? creadoPor,
  DateTime? fechaDeCreacion,
  DateTime? fechaDeActualizacion,
  int? recursoItemID,
  String? estadoRecursos,
  String? puesto,
  int? capacidadTotal,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'rol': rol,
      'totalDeCapacidad': totalDeCapacidad,
      'usoDeCapacidad': usoDeCapacidad,
      'esActivo': esActivo,
      'creadoPor': creadoPor,
      'fechaDeCreacion': fechaDeCreacion,
      'fechaDeActualizacion': fechaDeActualizacion,
      'recursoItemID': recursoItemID,
      'estadoRecursos': estadoRecursos,
      'puesto': puesto,
      'capacidadTotal': capacidadTotal,
    }.withoutNulls,
  );

  return firestoreData;
}

class RecursosRecordDocumentEquality implements Equality<RecursosRecord> {
  const RecursosRecordDocumentEquality();

  @override
  bool equals(RecursosRecord? e1, RecursosRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.rol == e2?.rol &&
        e1?.totalDeCapacidad == e2?.totalDeCapacidad &&
        e1?.usoDeCapacidad == e2?.usoDeCapacidad &&
        e1?.esActivo == e2?.esActivo &&
        e1?.creadoPor == e2?.creadoPor &&
        e1?.fechaDeCreacion == e2?.fechaDeCreacion &&
        e1?.fechaDeActualizacion == e2?.fechaDeActualizacion &&
        e1?.recursoItemID == e2?.recursoItemID &&
        e1?.estadoRecursos == e2?.estadoRecursos &&
        e1?.puesto == e2?.puesto &&
        e1?.capacidadTotal == e2?.capacidadTotal;
  }

  @override
  int hash(RecursosRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.rol,
        e?.totalDeCapacidad,
        e?.usoDeCapacidad,
        e?.esActivo,
        e?.creadoPor,
        e?.fechaDeCreacion,
        e?.fechaDeActualizacion,
        e?.recursoItemID,
        e?.estadoRecursos,
        e?.puesto,
        e?.capacidadTotal
      ]);

  @override
  bool isValidKey(Object? o) => o is RecursosRecord;
}
