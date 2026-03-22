import '/flutter_flow/flutter_flow_util.dart';
import 'crear_recurso_widget.dart' show CrearRecursoWidget;
import 'package:flutter/material.dart';

class CrearRecursoModel extends FlutterFlowModel<CrearRecursoWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextNom widget.
  FocusNode? textNomFocusNode;
  TextEditingController? textNomTextController;
  String? Function(BuildContext, String?)? textNomTextControllerValidator;
  // State field(s) for TextEmail widget.
  FocusNode? textEmailFocusNode;
  TextEditingController? textEmailTextController;
  String? Function(BuildContext, String?)? textEmailTextControllerValidator;
  // State field(s) for TextPos widget.
  FocusNode? textPosFocusNode;
  TextEditingController? textPosTextController;
  String? Function(BuildContext, String?)? textPosTextControllerValidator;
  // State field(s) for TextPhone widget.
  FocusNode? textPhoneFocusNode;
  TextEditingController? textPhoneTextController;
  String? Function(BuildContext, String?)? textPhoneTextControllerValidator;
  // State field(s) for Slider widget.
  double? sliderValue;
  // State field(s) for TextSkills widget.
  FocusNode? textSkillsFocusNode;
  TextEditingController? textSkillsTextController;
  String? Function(BuildContext, String?)? textSkillsTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController1?.dispose();

    textNomFocusNode?.dispose();
    textNomTextController?.dispose();

    textEmailFocusNode?.dispose();
    textEmailTextController?.dispose();

    textPosFocusNode?.dispose();
    textPosTextController?.dispose();

    textPhoneFocusNode?.dispose();
    textPhoneTextController?.dispose();

    textSkillsFocusNode?.dispose();
    textSkillsTextController?.dispose();
  }
}
