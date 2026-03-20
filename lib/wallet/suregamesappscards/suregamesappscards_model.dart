import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'suregamesappscards_widget.dart' show SuregamesappscardsWidget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';

class SuregamesappscardsModel
    extends FlutterFlowModel<SuregamesappscardsWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for status widget.
  FocusNode? statusFocusNode;
  TextEditingController? statusTextController;
  String? Function(BuildContext, String?)? statusTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for zone_id widget.
  FocusNode? zoneIdFocusNode;
  TextEditingController? zoneIdTextController;
  String? Function(BuildContext, String?)? zoneIdTextControllerValidator;
  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  // State field(s) for mobile widget.
  FocusNode? mobileFocusNode;
  TextEditingController? mobileTextController;
  String? Function(BuildContext, String?)? mobileTextControllerValidator;
  // State field(s) for refrence widget.
  FocusNode? refrenceFocusNode;
  TextEditingController? refrenceTextController;
  String? Function(BuildContext, String?)? refrenceTextControllerValidator;
  // Stores action output result for [Backend Call - API (Service Order)] action in Button widget.
  ApiCallResponse? apiResultp641;
  AudioPlayer? soundPlayer1;
  // Stores action output result for [Backend Call - API (Service Order)] action in Button widget.
  ApiCallResponse? apiResultp64;
  AudioPlayer? soundPlayer2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    statusFocusNode?.dispose();
    statusTextController?.dispose();

    textFieldFocusNode1?.dispose();
    textController2?.dispose();

    textFieldFocusNode2?.dispose();
    textController3?.dispose();

    zoneIdFocusNode?.dispose();
    zoneIdTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    mobileFocusNode?.dispose();
    mobileTextController?.dispose();

    refrenceFocusNode?.dispose();
    refrenceTextController?.dispose();
  }
}
