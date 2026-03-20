import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'shurshahn_widget.dart' show ShurshahnWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';

class ShurshahnModel extends FlutterFlowModel<ShurshahnWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Payment Message)] action in Button widget.
  ApiCallResponse? rCv;
  AudioPlayer? soundPlayer1;
  // Stores action output result for [Backend Call - API (Payment Message)] action in Button widget.
  ApiCallResponse? rCv2;
  AudioPlayer? soundPlayer2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
