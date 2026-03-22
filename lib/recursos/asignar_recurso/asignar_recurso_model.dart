import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'asignar_recurso_widget.dart' show AsignarRecursoWidget;
import 'package:flutter/material.dart';

class AsignarRecursoModel extends FlutterFlowModel<AsignarRecursoWidget> {
  ///  Local state fields for this page.

  double? porcentajeSeleccionado = 50.0;

  DocumentReference? recursoSeleccionadoRef;

  DocumentReference? proyectoSeleccionadoRef;

  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  // State field(s) for DropDown widget.
  String? dropDownValue2;
  FormFieldController<String>? dropDownValueController2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
