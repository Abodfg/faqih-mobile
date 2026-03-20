import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_button_tabbar.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/wakeel/shurshahn/shurshahn_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/permissions_util.dart';
import '/flutter_flow/random_data_util.dart' as random_data;
import 'dart:async';
import 'raseedym_widget.dart' show RaseedymWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RaseedymModel extends FlutterFlowModel<RaseedymWidget> {
  ///  Local state fields for this page.

  int selected = 0;

  int? loan = 0;

  String? loanym;

  String? number;

  ///  State fields for stateful widgets in this page.

  final formKey5 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  final formKey4 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // Stores action output result for [Custom Action - pickContactFromPhoneBook] action in Icon widget.
  String? mobile;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'd498iep2' /* رقم الهاتف مطلوب */,
      );
    }

    if (val.length < 9) {
      return FFLocalizations.of(context).getText(
        'bb3jt52o' /* الرجاء ادخال الرقم بطريقة صحيح... */,
      );
    }
    if (val.length > 9) {
      return FFLocalizations.of(context).getText(
        '3udjq193' /* الرجاء ادخال الرقم بطريقة صحيح... */,
      );
    }

    return null;
  }

  Completer<ApiCallResponse>? apiRequestCompleter;
  // State field(s) for chos widget.
  FormFieldController<List<String>>? chosValueController;
  String? get chosValue => chosValueController?.value?.firstOrNull;
  set chosValue(String? val) =>
      chosValueController?.value = val != null ? [val] : [];
  // State field(s) for TabBar widget.
  TabController? tabBarController1;
  int get tabBarCurrentIndex1 =>
      tabBarController1 != null ? tabBarController1!.index : 0;
  int get tabBarPreviousIndex1 =>
      tabBarController1 != null ? tabBarController1!.previousIndex : 0;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController1;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController2;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController3;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController4;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController5;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController6;

  // State field(s) for TabBar widget.
  TabController? tabBarController2;
  int get tabBarCurrentIndex2 =>
      tabBarController2 != null ? tabBarController2!.index : 0;
  int get tabBarPreviousIndex2 =>
      tabBarController2 != null ? tabBarController2!.previousIndex : 0;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController7;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController8;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController9;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController10;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController11;

  // State field(s) for amountsaba widget.
  FocusNode? amountsabaFocusNode;
  TextEditingController? amountsabaTextController;
  String? Function(BuildContext, String?)? amountsabaTextControllerValidator;
  String? _amountsabaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ga3gkpcb' /* المبلغ is required */,
      );
    }

    return null;
  }

  // State field(s) for chosyou22 widget.
  FormFieldController<List<String>>? chosyou22ValueController;
  String? get chosyou22Value => chosyou22ValueController?.value?.firstOrNull;
  set chosyou22Value(String? val) =>
      chosyou22ValueController?.value = val != null ? [val] : [];
  // State field(s) for TabBar widget.
  TabController? tabBarController3;
  int get tabBarCurrentIndex3 =>
      tabBarController3 != null ? tabBarController3!.index : 0;
  int get tabBarPreviousIndex3 =>
      tabBarController3 != null ? tabBarController3!.previousIndex : 0;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController12;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController13;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController14;

  // State field(s) for amountyou widget.
  FocusNode? amountyouFocusNode;
  TextEditingController? amountyouTextController;
  String? Function(BuildContext, String?)? amountyouTextControllerValidator;
  String? _amountyouTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '64zl2ep6' /* المبلغ مطلوب */,
      );
    }

    if (val.length < 3) {
      return FFLocalizations.of(context).getText(
        'uoj1vu71' /* اقل مبلغ هو300ريال */,
      );
    }

    return null;
  }

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController15;

  // State field(s) for TabBar widget.
  TabController? tabBarController4;
  int get tabBarCurrentIndex4 =>
      tabBarController4 != null ? tabBarController4!.index : 0;
  int get tabBarPreviousIndex4 =>
      tabBarController4 != null ? tabBarController4!.previousIndex : 0;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController16;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController17;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController18;

  // State field(s) for amountyouf widget.
  FocusNode? amountyoufFocusNode;
  TextEditingController? amountyoufTextController;
  String? Function(BuildContext, String?)? amountyoufTextControllerValidator;
  String? _amountyoufTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'gbqszt5c' /* المبلغ is required */,
      );
    }

    if (val.length < 3) {
      return FFLocalizations.of(context).getText(
        'ml15f9o4' /* اقل  مبلغ هو300ريال */,
      );
    }

    return null;
  }

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController19;

  // State field(s) for chosyou widget.
  FormFieldController<List<String>>? chosyouValueController;
  String? get chosyouValue => chosyouValueController?.value?.firstOrNull;
  set chosyouValue(String? val) =>
      chosyouValueController?.value = val != null ? [val] : [];
  // State field(s) for TabBar widget.
  TabController? tabBarController5;
  int get tabBarCurrentIndex5 =>
      tabBarController5 != null ? tabBarController5!.index : 0;
  int get tabBarPreviousIndex5 =>
      tabBarController5 != null ? tabBarController5!.previousIndex : 0;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController20;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController21;

  // Stores action output result for [Backend Call - API (Offers Management MessageYMOBILE)] action in Button widget.
  ApiCallResponse? apiResult0ol1you;
  // State field(s) for loan widget.
  FocusNode? loanFocusNode;
  TextEditingController? loanTextController;
  String? Function(BuildContext, String?)? loanTextControllerValidator;
  // State field(s) for chosymenmobile widget.
  FormFieldController<List<String>>? chosymenmobileValueController;
  String? get chosymenmobileValue =>
      chosymenmobileValueController?.value?.firstOrNull;
  set chosymenmobileValue(String? val) =>
      chosymenmobileValueController?.value = val != null ? [val] : [];
  // State field(s) for TabBar widget.
  TabController? tabBarController6;
  int get tabBarCurrentIndex6 =>
      tabBarController6 != null ? tabBarController6!.index : 0;
  int get tabBarPreviousIndex6 =>
      tabBarController6 != null ? tabBarController6!.previousIndex : 0;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController22;

  // State field(s) for Expandable1 widget.
  late ExpandableController expandable1ExpandableController1;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController23;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController24;

  // State field(s) for amountym widget.
  FocusNode? amountymFocusNode;
  TextEditingController? amountymTextController;
  String? Function(BuildContext, String?)? amountymTextControllerValidator;
  String? _amountymTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'rrusy9s5' /* المبلغ is required */,
      );
    }

    return null;
  }

  // State field(s) for TabBar widget.
  TabController? tabBarController7;
  int get tabBarCurrentIndex7 =>
      tabBarController7 != null ? tabBarController7!.index : 0;
  int get tabBarPreviousIndex7 =>
      tabBarController7 != null ? tabBarController7!.previousIndex : 0;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController25;

  // State field(s) for Expandable1 widget.
  late ExpandableController expandable1ExpandableController2;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController26;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController27;

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    amountsabaTextControllerValidator = _amountsabaTextControllerValidator;
    amountyouTextControllerValidator = _amountyouTextControllerValidator;
    amountyoufTextControllerValidator = _amountyoufTextControllerValidator;
    amountymTextControllerValidator = _amountymTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController1?.dispose();

    tabBarController1?.dispose();
    expandableExpandableController1.dispose();
    expandableExpandableController2.dispose();
    expandableExpandableController3.dispose();
    expandableExpandableController4.dispose();
    expandableExpandableController5.dispose();
    expandableExpandableController6.dispose();
    tabBarController2?.dispose();
    expandableExpandableController7.dispose();
    expandableExpandableController8.dispose();
    expandableExpandableController9.dispose();
    expandableExpandableController10.dispose();
    expandableExpandableController11.dispose();
    amountsabaFocusNode?.dispose();
    amountsabaTextController?.dispose();

    tabBarController3?.dispose();
    expandableExpandableController12.dispose();
    expandableExpandableController13.dispose();
    expandableExpandableController14.dispose();
    amountyouFocusNode?.dispose();
    amountyouTextController?.dispose();

    expandableExpandableController15.dispose();
    tabBarController4?.dispose();
    expandableExpandableController16.dispose();
    expandableExpandableController17.dispose();
    expandableExpandableController18.dispose();
    amountyoufFocusNode?.dispose();
    amountyoufTextController?.dispose();

    expandableExpandableController19.dispose();
    tabBarController5?.dispose();
    expandableExpandableController20.dispose();
    expandableExpandableController21.dispose();
    loanFocusNode?.dispose();
    loanTextController?.dispose();

    tabBarController6?.dispose();
    expandableExpandableController22.dispose();
    expandable1ExpandableController1.dispose();
    expandableExpandableController23.dispose();
    expandableExpandableController24.dispose();
    amountymFocusNode?.dispose();
    amountymTextController?.dispose();

    tabBarController7?.dispose();
    expandableExpandableController25.dispose();
    expandable1ExpandableController2.dispose();
    expandableExpandableController26.dispose();
    expandableExpandableController27.dispose();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
