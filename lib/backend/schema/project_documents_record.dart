import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProjectDocumentsRecord extends FirestoreRecord {
  ProjectDocumentsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "projectReference" field.
  DocumentReference? _projectReference;
  DocumentReference? get projectReference => _projectReference;
  bool hasProjectReference() => _projectReference != null;

  // "nombreDeArchivo" field.
  String? _nombreDeArchivo;
  String get nombreDeArchivo => _nombreDeArchivo ?? '';
  bool hasNombreDeArchivo() => _nombreDeArchivo != null;

  // "fileURL" field.
  String? _fileURL;
  String get fileURL => _fileURL ?? '';
  bool hasFileURL() => _fileURL != null;

  // "tipoDeArchivo" field.
  String? _tipoDeArchivo;
  String get tipoDeArchivo => _tipoDeArchivo ?? '';
  bool hasTipoDeArchivo() => _tipoDeArchivo != null;

  // "tamanoDelArchivo" field.
  int? _tamanoDelArchivo;
  int get tamanoDelArchivo => _tamanoDelArchivo ?? 0;
  bool hasTamanoDelArchivo() => _tamanoDelArchivo != null;

  // "SubidoPor" field.
  DocumentReference? _subidoPor;
  DocumentReference? get subidoPor => _subidoPor;
  bool hasSubidoPor() => _subidoPor != null;

  // "fechaDeSubida" field.
  DateTime? _fechaDeSubida;
  DateTime? get fechaDeSubida => _fechaDeSubida;
  bool hasFechaDeSubida() => _fechaDeSubida != null;

  void _initializeFields() {
    _projectReference = snapshotData['projectReference'] as DocumentReference?;
    _nombreDeArchivo = snapshotData['nombreDeArchivo'] as String?;
    _fileURL = snapshotData['fileURL'] as String?;
    _tipoDeArchivo = snapshotData['tipoDeArchivo'] as String?;
    _tamanoDelArchivo = castToType<int>(snapshotData['tamanoDelArchivo']);
    _subidoPor = snapshotData['SubidoPor'] as DocumentReference?;
    _fechaDeSubida = snapshotData['fechaDeSubida'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('projectDocuments');

  static Stream<ProjectDocumentsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProjectDocumentsRecord.fromSnapshot(s));

  static Future<ProjectDocumentsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ProjectDocumentsRecord.fromSnapshot(s));

  static ProjectDocumentsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProjectDocumentsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProjectDocumentsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProjectDocumentsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProjectDocumentsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProjectDocumentsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProjectDocumentsRecordData({
  DocumentReference? projectReference,
  String? nombreDeArchivo,
  String? fileURL,
  String? tipoDeArchivo,
  int? tamanoDelArchivo,
  DocumentReference? subidoPor,
  DateTime? fechaDeSubida,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'projectReference': projectReference,
      'nombreDeArchivo': nombreDeArchivo,
      'fileURL': fileURL,
      'tipoDeArchivo': tipoDeArchivo,
      'tamanoDelArchivo': tamanoDelArchivo,
      'SubidoPor': subidoPor,
      'fechaDeSubida': fechaDeSubida,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProjectDocumentsRecordDocumentEquality
    implements Equality<ProjectDocumentsRecord> {
  const ProjectDocumentsRecordDocumentEquality();

  @override
  bool equals(ProjectDocumentsRecord? e1, ProjectDocumentsRecord? e2) {
    return e1?.projectReference == e2?.projectReference &&
        e1?.nombreDeArchivo == e2?.nombreDeArchivo &&
        e1?.fileURL == e2?.fileURL &&
        e1?.tipoDeArchivo == e2?.tipoDeArchivo &&
        e1?.tamanoDelArchivo == e2?.tamanoDelArchivo &&
        e1?.subidoPor == e2?.subidoPor &&
        e1?.fechaDeSubida == e2?.fechaDeSubida;
  }

  @override
  int hash(ProjectDocumentsRecord? e) => const ListEquality().hash([
        e?.projectReference,
        e?.nombreDeArchivo,
        e?.fileURL,
        e?.tipoDeArchivo,
        e?.tamanoDelArchivo,
        e?.subidoPor,
        e?.fechaDeSubida
      ]);

  @override
  bool isValidKey(Object? o) => o is ProjectDocumentsRecord;
}
