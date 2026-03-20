import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/wallet/suregamesappscards/suregamesappscards_widget.dart';
import '/wallet/suregamesappscardsdontapi/suregamesappscardsdontapi_widget.dart';
import 'dart:ui';
import '/flutter_flow/random_data_util.dart' as random_data;
import 'daitail_widget.dart' show DaitailWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DaitailModel extends FlutterFlowModel<DaitailWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for PACKAGE widget.
  FocusNode? packageFocusNode;
  TextEditingController? packageTextController;
  String? Function(BuildContext, String?)? packageTextControllerValidator;
  // State field(s) for PRICED widget.
  FocusNode? pricedFocusNode;
  TextEditingController? pricedTextController;
  String? Function(BuildContext, String?)? pricedTextControllerValidator;
  // State field(s) for PRICER widget.
  FocusNode? pricerFocusNode;
  TextEditingController? pricerTextController;
  String? Function(BuildContext, String?)? pricerTextControllerValidator;
  // State field(s) for numberref widget.
  FocusNode? numberrefFocusNode;
  TextEditingController? numberrefTextController;
  String? Function(BuildContext, String?)? numberrefTextControllerValidator;
  // State field(s) for player_id widget.
  FocusNode? playerIdFocusNode;
  TextEditingController? playerIdTextController;
  String? Function(BuildContext, String?)? playerIdTextControllerValidator;
  String? _playerIdTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'rzs7682r' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for zone_id widget.
  FocusNode? zoneIdFocusNode;
  TextEditingController? zoneIdTextController;
  String? Function(BuildContext, String?)? zoneIdTextControllerValidator;
  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '7zmefvi4' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for server_name widget.
  FocusNode? serverNameFocusNode;
  TextEditingController? serverNameTextController;
  String? Function(BuildContext, String?)? serverNameTextControllerValidator;
  String? _serverNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'z99k4htk' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for whatsapp widget.
  FocusNode? whatsappFocusNode;
  TextEditingController? whatsappTextController;
  String? Function(BuildContext, String?)? whatsappTextControllerValidator;
  String? _whatsappTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'o6lpuveq' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for card_no widget.
  FocusNode? cardNoFocusNode;
  TextEditingController? cardNoTextController;
  String? Function(BuildContext, String?)? cardNoTextControllerValidator;
  String? _cardNoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '80tp0ye4' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for NAME widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;

  @override
  void initState(BuildContext context) {
    playerIdTextControllerValidator = _playerIdTextControllerValidator;
    emailTextControllerValidator = _emailTextControllerValidator;
    serverNameTextControllerValidator = _serverNameTextControllerValidator;
    whatsappTextControllerValidator = _whatsappTextControllerValidator;
    cardNoTextControllerValidator = _cardNoTextControllerValidator;
  }

  @override
  void dispose() {
    packageFocusNode?.dispose();
    packageTextController?.dispose();

    pricedFocusNode?.dispose();
    pricedTextController?.dispose();

    pricerFocusNode?.dispose();
    pricerTextController?.dispose();

    numberrefFocusNode?.dispose();
    numberrefTextController?.dispose();

    playerIdFocusNode?.dispose();
    playerIdTextController?.dispose();

    zoneIdFocusNode?.dispose();
    zoneIdTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    serverNameFocusNode?.dispose();
    serverNameTextController?.dispose();

    whatsappFocusNode?.dispose();
    whatsappTextController?.dispose();

    cardNoFocusNode?.dispose();
    cardNoTextController?.dispose();

    nameFocusNode?.dispose();
    nameTextController?.dispose();
  }
}
