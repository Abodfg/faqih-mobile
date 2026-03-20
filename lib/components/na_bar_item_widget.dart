import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'na_bar_item_model.dart';
export 'na_bar_item_model.dart';

class NaBarItemWidget extends StatefulWidget {
  const NaBarItemWidget({
    super.key,
    String? actiePage,
    String? currentItemName,
    required this.unselectedIcon,
    required this.selectedIcon,
  })  : this.actiePage = actiePage ?? 'Home',
        this.currentItemName = currentItemName ?? 'Home';

  final String actiePage;
  final String currentItemName;
  final Widget? unselectedIcon;
  final Widget? selectedIcon;

  @override
  State<NaBarItemWidget> createState() => _NaBarItemWidgetState();
}

class _NaBarItemWidgetState extends State<NaBarItemWidget> {
  late NaBarItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NaBarItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      decoration: BoxDecoration(),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Stack(
            children: [
              if (widget!.actiePage != widget!.currentItemName)
                widget!.unselectedIcon!,
              if (widget!.actiePage == widget!.currentItemName)
                widget!.selectedIcon!,
            ],
          ),
          Text(
            widget!.currentItemName,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.tajawal(
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: valueOrDefault<Color>(
                    widget!.actiePage == widget!.currentItemName
                        ? FlutterFlowTheme.of(context).primaryText
                        : FlutterFlowTheme.of(context).secondaryText,
                    FlutterFlowTheme.of(context).secondaryText,
                  ),
                  fontSize: 12.0,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
        ],
      ),
    );
  }
}
