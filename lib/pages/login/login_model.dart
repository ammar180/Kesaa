import 'package:kesaa/utils/result.dart';
import 'package:pocketbase/pocketbase.dart';

import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_widget.dart' show LoginWidget;
import 'package:flutter/material.dart';

class LoginModel extends FlutterFlowModel<LoginWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for text_employeeCode widget.
  FocusNode? textEmployeeCodeFocusNode;
  TextEditingController? textEmployeeCodeTextController;
  String? Function(BuildContext, String?)?
      textEmployeeCodeTextControllerValidator;
  String? _textEmployeeCodeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '8fwz69eg' /* كود الموظف مطلوب */,
      );
    }

    return null;
  }

  // State field(s) for password widget.
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;
  String? _passwordTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'fooz2fkw' /* كلمة المرور مطلوبة */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (login)] action in Button widget.
  Result<RecordAuth>? authResponse;

  @override
  void initState(BuildContext context) {
    textEmployeeCodeTextControllerValidator =
        _textEmployeeCodeTextControllerValidator;
    passwordVisibility = false;
    passwordTextControllerValidator = _passwordTextControllerValidator;
  }

  @override
  void dispose() {
    textEmployeeCodeFocusNode?.dispose();
    textEmployeeCodeTextController?.dispose();

    passwordFocusNode?.dispose();
    passwordTextController?.dispose();
  }
}
