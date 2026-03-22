import '/flutter_flow/flutter_flow_util.dart';
import '/proyectos/project_component/project_component_widget.dart';
import '/recursos/resource_tab_component/resource_tab_component_widget.dart';
import '/index.dart';
import 'home_page_main_widget.dart' show HomePageMainWidget;
import 'package:flutter/material.dart';

class HomePageMainModel extends FlutterFlowModel<HomePageMainWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for ResourceTabComponent component.
  late ResourceTabComponentModel resourceTabComponentModel;
  // Model for ProjectComponent component.
  late ProjectComponentModel projectComponentModel;

  @override
  void initState(BuildContext context) {
    resourceTabComponentModel =
        createModel(context, () => ResourceTabComponentModel());
    projectComponentModel = createModel(context, () => ProjectComponentModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    resourceTabComponentModel.dispose();
    projectComponentModel.dispose();
  }
}
