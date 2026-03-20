import '/auth/supabase_auth/auth_util.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pay4g/processshahnditail/processshahnditail_widget.dart';
import '/wakeel/network2/network2_widget.dart';
import '/wakeel/topup/topup_widget.dart';
import '/wakeel/walet/walet_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'homenew_widget.dart' show HomenewWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomenewModel extends FlutterFlowModel<HomenewWidget> {
  ///  Local state fields for this page.

  bool shoyemen = true;

  bool shodollar = true;

  int? bottomAdd = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController1;
  int carouselCurrentIndex1 = 2;

  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController2;
  int carouselCurrentIndex2 = 1;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
