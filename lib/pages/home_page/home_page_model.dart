import '/flutter_flow/flutter_flow_util.dart';
import '../home_option_card/home_option_card_widget.dart';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  Local state fields for this page.

  bool drawerOpenState = false;

  String? fcmToken;

  ///  State fields for stateful widgets in this page.

  // Model for HomeOptionCard component.
  late HomeOptionCardModel homeOptionCardModel1;
  // Model for HomeOptionCard component.
  late HomeOptionCardModel homeOptionCardModel2;
  // Model for HomeOptionCard component.
  late HomeOptionCardModel homeOptionCardModel3;
  // Model for HomeOptionCard component.
  late HomeOptionCardModel homeOptionCardModel4;
  // Model for HomeOptionCard component.
  late HomeOptionCardModel homeOptionCardModel5;
  // Model for HomeOptionCard component.
  late HomeOptionCardModel homeOptionCardModel6;
  // Model for HomeOptionCard component.
  late HomeOptionCardModel homeOptionCardModel7;
  // Model for HomeOptionCard component.
  late HomeOptionCardModel homeOptionCardModel8;
  // Model for DrawerComp component.

  @override
  void initState(BuildContext context) {
    homeOptionCardModel1 = createModel(context, () => HomeOptionCardModel());
    homeOptionCardModel2 = createModel(context, () => HomeOptionCardModel());
    homeOptionCardModel3 = createModel(context, () => HomeOptionCardModel());
    homeOptionCardModel4 = createModel(context, () => HomeOptionCardModel());
    homeOptionCardModel5 = createModel(context, () => HomeOptionCardModel());
    homeOptionCardModel6 = createModel(context, () => HomeOptionCardModel());
    homeOptionCardModel7 = createModel(context, () => HomeOptionCardModel());
    homeOptionCardModel8 = createModel(context, () => HomeOptionCardModel());
  }

  @override
  void dispose() {
    homeOptionCardModel1.dispose();
    homeOptionCardModel2.dispose();
    homeOptionCardModel3.dispose();
    homeOptionCardModel4.dispose();
    homeOptionCardModel5.dispose();
    homeOptionCardModel6.dispose();
    homeOptionCardModel7.dispose();
    homeOptionCardModel8.dispose();
  }
}
