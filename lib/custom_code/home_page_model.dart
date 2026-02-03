import '/flutter_flow/flutter_flow_util.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;

  // State field(s) for search TextField
  FocusNode? searchFocusNode;
  TextEditingController? searchController;
  String? Function(BuildContext, String?)? searchControllerValidator;

  // State field(s) for project search TextField
  FocusNode? projectSearchFocusNode;
  TextEditingController? projectSearchController;
  String? Function(BuildContext, String?)? projectSearchControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
    searchFocusNode?.dispose();
    searchController?.dispose();
    projectSearchFocusNode?.dispose();
    projectSearchController?.dispose();
  }
}
