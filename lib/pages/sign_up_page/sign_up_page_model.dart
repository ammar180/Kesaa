import '/flutter_flow/flutter_flow_util.dart';
import 'sign_up_page_widget.dart' show SignUpPageWidget;
import 'package:flutter/material.dart';

class SignUpPageModel extends FlutterFlowModel<SignUpPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for name_field widget.
  FocusNode? nameFieldFocusNode;
  TextEditingController? nameFieldTextController;
  String? Function(BuildContext, String?)? nameFieldTextControllerValidator;
  String? _nameFieldTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'l8s98555' /* Name is required */,
      );
    }

    return null;
  }

  // State field(s) for phone_field widget.
  FocusNode? phoneFieldFocusNode;
  TextEditingController? phoneFieldTextController;
  String? Function(BuildContext, String?)? phoneFieldTextControllerValidator;
  String? _phoneFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '7nsz4ok9' /* Phone number is required */,
      );
    }

    return null;
  }

  // State field(s) for signup_email_field widget.
  FocusNode? signupEmailFieldFocusNode;
  TextEditingController? signupEmailFieldTextController;
  String? Function(BuildContext, String?)?
      signupEmailFieldTextControllerValidator;
  String? _signupEmailFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'smgx8zm6' /* Email is required */,
      );
    }

    return null;
  }

  // State field(s) for signup_passwrod_field widget.
  FocusNode? signupPasswordFieldFocusNode;
  TextEditingController? signupPasswordFieldTextController;
  late bool signupPasswordFieldVisibility;
  String? Function(BuildContext, String?)?
      signupPasswordFieldTextControllerValidator;
  // State field(s) for signup_confirm_passwrod_field widget.
  FocusNode? signupConfirmPasswordFieldFocusNode;
  TextEditingController? signupConfirmPasswordFieldTextController;
  late bool signupConfirmPasswordFieldVisibility;
  String? Function(BuildContext, String?)?
      signupConfirmPasswordFieldTextControllerValidator;

  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    nameFieldTextControllerValidator = _nameFieldTextControllerValidator;
    phoneFieldTextControllerValidator = _phoneFieldTextControllerValidator;
    signupEmailFieldTextControllerValidator =
        _signupEmailFieldTextControllerValidator;
    signupPasswordFieldVisibility = false;
    signupConfirmPasswordFieldVisibility = false;
  }

  @override
  void dispose() {
    nameFieldFocusNode?.dispose();
    nameFieldTextController?.dispose();

    phoneFieldFocusNode?.dispose();
    phoneFieldTextController?.dispose();

    signupEmailFieldFocusNode?.dispose();
    signupEmailFieldTextController?.dispose();

    signupPasswordFieldFocusNode?.dispose();
    signupPasswordFieldTextController?.dispose();

    signupConfirmPasswordFieldFocusNode?.dispose();
    signupConfirmPasswordFieldTextController?.dispose();
  }
}
