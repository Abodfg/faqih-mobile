import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'searchprocece_widget.dart' show SearchproceceWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SearchproceceModel extends FlutterFlowModel<SearchproceceWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for reference5 widget.
  FocusNode? reference5FocusNode;
  TextEditingController? reference5TextController;
  String? Function(BuildContext, String?)? reference5TextControllerValidator;
  // Stores action output result for [Backend Call - API (Query Order By Refrence)] action in Button widget.
  ApiCallResponse? apiResulti6j;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    reference5FocusNode?.dispose();
    reference5TextController?.dispose();
  }
}
