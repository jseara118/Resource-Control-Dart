import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'edit_project_widget.dart' show EditProjectWidget;
import 'package:flutter/material.dart';

class EditProjectModel extends FlutterFlowModel<EditProjectWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  DateTime? datePicked1;
  // State field(s) for FechaInicio widget.
  FocusNode? fechaInicioFocusNode1;
  TextEditingController? fechaInicioTextController1;
  String? Function(BuildContext, String?)? fechaInicioTextController1Validator;
  DateTime? datePicked2;
  // State field(s) for FechaInicio widget.
  FocusNode? fechaInicioFocusNode2;
  TextEditingController? fechaInicioTextController2;
  String? Function(BuildContext, String?)? fechaInicioTextController2Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    fechaInicioFocusNode1?.dispose();
    fechaInicioTextController1?.dispose();

    fechaInicioFocusNode2?.dispose();
    fechaInicioTextController2?.dispose();
  }
}
