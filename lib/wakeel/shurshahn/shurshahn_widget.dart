import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';
import 'shurshahn_model.dart';
export 'shurshahn_model.dart';

class ShurshahnWidget extends StatefulWidget {
  const ShurshahnWidget({
    super.key,
    this.typenet,
    this.namenet,
  });

  final String? typenet;
  final String? namenet;

  @override
  State<ShurshahnWidget> createState() => _ShurshahnWidgetState();
}

class _ShurshahnWidgetState extends State<ShurshahnWidget> {
  late ShurshahnModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ShurshahnModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: 500.0,
      constraints: BoxConstraints(
        maxWidth: 570.0,
      ),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(6.0),
      ),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.all(12.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(
                  width: 40.0,
                  child: Divider(
                    height: 2.0,
                    thickness: 1.0,
                    color: Color(0xFFE5E7EB),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 48.0,
                        height: 48.0,
                        decoration: BoxDecoration(
                          color: Color(0x4D9489F5),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Color(0xFF6F61EF),
                            width: 2.0,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(2.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(40.0),
                            child: Image.asset(
                              'assets/images/FAQIH_MOBILE_(2).png',
                              width: 60.0,
                              height: 60.0,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Stack(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        children: [
                          Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Container(
                              width: 120.0,
                              height: 4.0,
                              decoration: BoxDecoration(
                                color: Color(0xFFE5E7EB),
                                borderRadius: BorderRadius.circular(2.0),
                              ),
                            ),
                          ),
                          Container(
                            width: 44.0,
                            height: 44.0,
                            decoration: BoxDecoration(
                              color: Color(0xFFE5E7EB),
                              shape: BoxShape.circle,
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Icon(
                              Icons.ads_click,
                              color: Color(0xFF606A85),
                              size: 32.0,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 48.0,
                        height: 48.0,
                        decoration: BoxDecoration(
                          color: Color(0x4D9489F5),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Color(0xFF6F61EF),
                            width: 2.0,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(2.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(40.0),
                            child: Image.asset(
                              'assets/images/Polish__.jpg',
                              width: 60.0,
                              height: 60.0,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 16.0)),
                  ),
                ),
                Text(
                  FFAppState().shanraseed.sno,
                  textAlign: TextAlign.end,
                  style: FlutterFlowTheme.of(context).displaySmall.override(
                        font: GoogleFonts.outfit(
                          fontWeight: FontWeight.w600,
                          fontStyle: FlutterFlowTheme.of(context)
                              .displaySmall
                              .fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primaryText,
                        fontSize: 17.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).displaySmall.fontStyle,
                      ),
                ),
                Text(
                  FFLocalizations.of(context).getText(
                    'wnwzi8bt' /* الإجمالي */,
                  ),
                  style: FlutterFlowTheme.of(context).labelMedium.override(
                        font: GoogleFonts.plusJakartaSans(
                          fontWeight: FontWeight.w500,
                          fontStyle: FlutterFlowTheme.of(context)
                              .labelMedium
                              .fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).secondaryText,
                        fontSize: 14.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelMedium.fontStyle,
                      ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      FFAppState().shanraseed.coast.toString(),
                      textAlign: TextAlign.end,
                      style:
                          FlutterFlowTheme.of(context).headlineSmall.override(
                                font: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).primaryText,
                                fontSize: 20.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontStyle,
                              ),
                    ),
                    Text(
                      FFLocalizations.of(context).getText(
                        '2iw8wz8u' /* ر.ي */,
                      ),
                      textAlign: TextAlign.end,
                      style:
                          FlutterFlowTheme.of(context).headlineSmall.override(
                                font: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                                color: Color(0xFFA1D5F9),
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontStyle,
                              ),
                    ),
                  ],
                ),
                Divider(
                  height: 2.0,
                  thickness: 1.0,
                  color: Color(0xFFE5E7EB),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FFButtonWidget(
                        onPressed: () async {
                          Navigator.pop(context);
                        },
                        text: FFLocalizations.of(context).getText(
                          '1a5d9twr' /* تعديل */,
                        ),
                        options: FFButtonOptions(
                          height: 36.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: Colors.white,
                          textStyle:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.plusJakartaSans(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF15161E),
                                    fontSize: 14.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          elevation: 0.0,
                          borderSide: BorderSide(
                            color: Color(0xFFE5E7EB),
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(12.0),
                          hoverColor:
                              FlutterFlowTheme.of(context).secondaryText,
                          hoverBorderSide: BorderSide(
                            color: Color(0xFFE5E7EB),
                            width: 2.0,
                          ),
                          hoverTextColor: Color(0xFF15161E),
                          hoverElevation: 3.0,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 8.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: RichText(
                          textScaler: MediaQuery.of(context).textScaler,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: FFLocalizations.of(context).getText(
                                  '4z6ojw4u' /* نوع الشبكة
 */
                                  ,
                                ),
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text: valueOrDefault<String>(
                                  widget!.typenet,
                                  'type',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .override(
                                      font: GoogleFonts.plusJakartaSans(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontStyle,
                                      lineHeight: 1.5,
                                    ),
                              )
                            ],
                            style: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.plusJakartaSans(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: RichText(
                          textScaler: MediaQuery.of(context).textScaler,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: FFLocalizations.of(context).getText(
                                  'da3mi1o2' /* اسم الشبكة
 */
                                  ,
                                ),
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text: valueOrDefault<String>(
                                  widget!.namenet,
                                  'name',
                                ),
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.0,
                                ),
                              )
                            ],
                            style: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.plusJakartaSans(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 12.0)),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 8.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: RichText(
                          textScaler: MediaQuery.of(context).textScaler,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: FFLocalizations.of(context).getText(
                                  '4c8v45lo' /* اسم الباقة 
 */
                                  ,
                                ),
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text: FFAppState().shanraseed.ofername,
                                style: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .override(
                                      font: GoogleFonts.plusJakartaSans(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontStyle,
                                      lineHeight: 1.5,
                                    ),
                              )
                            ],
                            style: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.plusJakartaSans(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: RichText(
                          textScaler: MediaQuery.of(context).textScaler,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: FFLocalizations.of(context).getText(
                                  'qxkud8n6' /* رقم الهاتف
 */
                                  ,
                                ),
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text: FFAppState().shanraseed.sno,
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.0,
                                ),
                              )
                            ],
                            style: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.plusJakartaSans(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 12.0)),
                  ),
                ),
                FutureBuilder<List<UsersRow>>(
                  future: UsersTable().querySingleRow(
                    queryFn: (q) => q.eqOrNull(
                      'user-id',
                      currentUserUid,
                    ),
                  ),
                  builder: (context, snapshot) {
                    // Customize what your widget looks like when it's loading.
                    if (!snapshot.hasData) {
                      return Center(
                        child: SizedBox(
                          width: 44.0,
                          height: 44.0,
                          child: SpinKitRipple(
                            color: Color(0xFF0355FF),
                            size: 44.0,
                          ),
                        ),
                      );
                    }
                    List<UsersRow> columnUsersRowList = snapshot.data!;

                    final columnUsersRow = columnUsersRowList.isNotEmpty
                        ? columnUsersRowList.first
                        : null;

                    return Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        if (widget!.namenet == 'يمن موبايل')
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                10.0, 0.0, 10.0, 0.0),
                            child: FutureBuilder<List<WalletRow>>(
                              future: WalletTable().querySingleRow(
                                queryFn: (q) => q.eqOrNull(
                                  'user_id',
                                  currentUserUid,
                                ),
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 44.0,
                                      height: 44.0,
                                      child: SpinKitRipple(
                                        color: Color(0xFF0355FF),
                                        size: 44.0,
                                      ),
                                    ),
                                  );
                                }
                                List<WalletRow> buttonWalletRowList =
                                    snapshot.data!;

                                final buttonWalletRow =
                                    buttonWalletRowList.isNotEmpty
                                        ? buttonWalletRowList.first
                                        : null;

                                return FFButtonWidget(
                                  onPressed: () async {
                                    if (buttonWalletRow!.walletYe! >=
                                        FFAppState().shanraseed.coast) {
                                      await TransactionsTable().insert({
                                        'user_id': currentUserUid,
                                        'amount': FFAppState().shanraseed.coast,
                                        'phone_number':
                                            FFAppState().shanraseed.sno,
                                        'action_type': widget!.namenet,
                                        'custom_reference': FFAppState()
                                            .shanraseed
                                            .numberref
                                            .toString(),
                                        'description':
                                            FFAppState().shanraseed.ofername,
                                      });
                                      _model.rCv =
                                          await PaymentMessageCall.call(
                                        ac: 7100,
                                        sc: FFAppState()
                                            .shanraseed
                                            .sc
                                            .toString(),
                                        sno: FFAppState().shanraseed.sno,
                                        mt: FFAppState().shanraseed.mt,
                                        ref: FFAppState().shanraseed.numberref,
                                        sac: FFAppState().shanraseed.sac,
                                        rem: 'done',
                                        cost: FFAppState().shanraseed.coast,
                                        amt: FFAppState()
                                            .shanraseed
                                            .amt
                                            .toString(),
                                      );

                                      await OffersManagementMessageYMOBILECall
                                          .call(
                                        ac: 4002,
                                        sc: 42103,
                                        sno: FFAppState().shanraseed.sno,
                                        sac: FFAppState().shanraseed.sac,
                                      );

                                      FFAppState().status = getJsonField(
                                        (_model.rCv?.jsonBody ?? ''),
                                        r'''$.RC''',
                                      );
                                      safeSetState(() {});
                                      if (FFAppState().status == 0) {
                                        await TransactionsTable().update(
                                          data: {
                                            'status': 'true',
                                            'provider_reference': getJsonField(
                                              (_model.rCv?.jsonBody ?? ''),
                                              r'''$.MSG''',
                                            ).toString(),
                                            'error_code': getJsonField(
                                              (_model.rCv?.jsonBody ?? ''),
                                              r'''$.RC''',
                                            ).toString(),
                                          },
                                          matchingRows: (rows) => rows.eqOrNull(
                                            'custom_reference',
                                            FFAppState()
                                                .shanraseed
                                                .numberref
                                                .toString(),
                                          ),
                                        );

                                        context.goNamed(
                                          DoneraseeedWidget.routeName,
                                          queryParameters: {
                                            'sno': serializeParam(
                                              FFAppState().shanraseed.sno,
                                              ParamType.String,
                                            ),
                                            'numberref': serializeParam(
                                              FFAppState().shanraseed.numberref,
                                              ParamType.int,
                                            ),
                                            'cost': serializeParam(
                                              FFAppState().shanraseed.coast,
                                              ParamType.double,
                                            ),
                                          }.withoutNulls,
                                        );

                                        _model.soundPlayer1 ??= AudioPlayer();
                                        if (_model.soundPlayer1!.playing) {
                                          await _model.soundPlayer1!.stop();
                                        }
                                        _model.soundPlayer1!.setVolume(1.0);
                                        _model.soundPlayer1!
                                            .setAsset(
                                                'assets/audios/yp76v_.mp3')
                                            .then((_) =>
                                                _model.soundPlayer1!.play());
                                      } else {
                                        await TransactionsTable().update(
                                          data: {
                                            'status': 'فاشله',
                                            'provider_reference': getJsonField(
                                              (_model.rCv?.jsonBody ?? ''),
                                              r'''$.MSG''',
                                            ).toString(),
                                            'error_code': getJsonField(
                                              (_model.rCv?.jsonBody ?? ''),
                                              r'''$.RC''',
                                            ).toString(),
                                          },
                                          matchingRows: (rows) => rows.eqOrNull(
                                            'custom_reference',
                                            FFAppState()
                                                .shanraseed
                                                .numberref
                                                .toString(),
                                          ),
                                        );
                                        await showDialog(
                                          context: context,
                                          builder: (alertDialogContext) {
                                            return AlertDialog(
                                              title: Text('خطأ في الشحن'),
                                              content: Text(getJsonField(
                                                (_model.rCv?.jsonBody ?? ''),
                                                r'''$.MSG''',
                                              ).toString()),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(
                                                          alertDialogContext),
                                                  child: Text('Ok'),
                                                ),
                                              ],
                                            );
                                          },
                                        );

                                        context
                                            .pushNamed(HomenewWidget.routeName);

                                        FFAppState().LOANYE = '';
                                        FFAppState().shanraseed =
                                            ShahnraseedStruct();
                                        FFAppState().shahn =
                                            ShahngamesappcardStruct();
                                        FFAppState().loanym = 0.0;
                                        safeSetState(() {});
                                      }
                                    } else {
                                      await showDialog(
                                        context: context,
                                        builder: (alertDialogContext) {
                                          return AlertDialog(
                                            title: Text('رصيدك لا يكفي!'),
                                            content: Text(
                                                'قم بتغذية رصيدك لإكمال العملية.'),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(
                                                    alertDialogContext),
                                                child: Text('موافق'),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    }

                                    safeSetState(() {});
                                  },
                                  text: FFLocalizations.of(context).getText(
                                    'b0za2tul' /* تأكــــيد العميلة */,
                                  ),
                                  options: FFButtonOptions(
                                    width: double.infinity,
                                    height: 45.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        24.0, 0.0, 24.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: Color(0xFF024F85),
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.plusJakartaSans(
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color: Colors.white,
                                          fontSize: 16.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 3.0,
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                );
                              },
                            ),
                          ),
                        if (widget!.namenet != 'يمن موبايل')
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                10.0, 0.0, 10.0, 0.0),
                            child: FutureBuilder<List<WalletRow>>(
                              future: WalletTable().querySingleRow(
                                queryFn: (q) => q.eqOrNull(
                                  'user_id',
                                  currentUserUid,
                                ),
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 44.0,
                                      height: 44.0,
                                      child: SpinKitRipple(
                                        color: Color(0xFF0355FF),
                                        size: 44.0,
                                      ),
                                    ),
                                  );
                                }
                                List<WalletRow> buttonWalletRowList =
                                    snapshot.data!;

                                final buttonWalletRow =
                                    buttonWalletRowList.isNotEmpty
                                        ? buttonWalletRowList.first
                                        : null;

                                return FFButtonWidget(
                                  onPressed: () async {
                                    if (buttonWalletRow!.walletYe! >=
                                        FFAppState().shanraseed.coast) {
                                      await TransactionsTable().insert({
                                        'user_id': currentUserUid,
                                        'amount': FFAppState().shanraseed.coast,
                                        'phone_number':
                                            FFAppState().shanraseed.sno,
                                        'action_type': widget!.namenet,
                                        'custom_reference': FFAppState()
                                            .shanraseed
                                            .numberref
                                            .toString(),
                                        'description':
                                            FFAppState().shanraseed.ofername,
                                      });
                                      _model.rCv2 =
                                          await PaymentMessageCall.call(
                                        ac: FFAppState().shanraseed.ac,
                                        sc: FFAppState()
                                            .shanraseed
                                            .sc
                                            .toString(),
                                        sno: FFAppState().shanraseed.sno,
                                        mt: FFAppState().shanraseed.mt,
                                        ref: FFAppState().shanraseed.numberref,
                                        sac: FFAppState().shanraseed.sac,
                                        rem: 'done',
                                        cost: FFAppState().shanraseed.coast,
                                        amt: FFAppState()
                                            .shanraseed
                                            .amt
                                            .toString(),
                                      );

                                      FFAppState().status = getJsonField(
                                        (_model.rCv2?.jsonBody ?? ''),
                                        r'''$.RC''',
                                      );
                                      safeSetState(() {});
                                      if (FFAppState().status == 0) {
                                        await TransactionsTable().update(
                                          data: {
                                            'status': 'true',
                                            'provider_reference': getJsonField(
                                              (_model.rCv2?.jsonBody ?? ''),
                                              r'''$.MSG''',
                                            ).toString(),
                                            'error_code': getJsonField(
                                              (_model.rCv2?.jsonBody ?? ''),
                                              r'''$.RC''',
                                            ).toString(),
                                          },
                                          matchingRows: (rows) => rows.eqOrNull(
                                            'custom_reference',
                                            FFAppState()
                                                .shanraseed
                                                .numberref
                                                .toString(),
                                          ),
                                        );

                                        context.goNamed(
                                          DoneraseeedWidget.routeName,
                                          queryParameters: {
                                            'sno': serializeParam(
                                              FFAppState().shanraseed.sno,
                                              ParamType.String,
                                            ),
                                            'numberref': serializeParam(
                                              FFAppState().shanraseed.numberref,
                                              ParamType.int,
                                            ),
                                            'cost': serializeParam(
                                              FFAppState().shanraseed.coast,
                                              ParamType.double,
                                            ),
                                          }.withoutNulls,
                                        );

                                        _model.soundPlayer2 ??= AudioPlayer();
                                        if (_model.soundPlayer2!.playing) {
                                          await _model.soundPlayer2!.stop();
                                        }
                                        _model.soundPlayer2!.setVolume(1.0);
                                        _model.soundPlayer2!
                                            .setAsset(
                                                'assets/audios/yp76v_.mp3')
                                            .then((_) =>
                                                _model.soundPlayer2!.play());

                                        FFAppState().LOANYE = '';
                                        FFAppState().shanraseed =
                                            ShahnraseedStruct();
                                        FFAppState().shahn =
                                            ShahngamesappcardStruct();
                                        FFAppState().loanym = 0.0;
                                        safeSetState(() {});
                                      } else {
                                        await TransactionsTable().update(
                                          data: {
                                            'status': 'فاشله',
                                            'provider_reference': getJsonField(
                                              (_model.rCv2?.jsonBody ?? ''),
                                              r'''$.MSG''',
                                            ).toString(),
                                            'error_code': getJsonField(
                                              (_model.rCv2?.jsonBody ?? ''),
                                              r'''$.RC''',
                                            ).toString(),
                                          },
                                          matchingRows: (rows) => rows.eqOrNull(
                                            'custom_reference',
                                            FFAppState()
                                                .shanraseed
                                                .numberref
                                                .toString(),
                                          ),
                                        );
                                        await showDialog(
                                          context: context,
                                          builder: (alertDialogContext) {
                                            return AlertDialog(
                                              title: Text('خطأ في الشحن'),
                                              content: Text(getJsonField(
                                                (_model.rCv2?.jsonBody ?? ''),
                                                r'''$.MSG''',
                                              ).toString()),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(
                                                          alertDialogContext),
                                                  child: Text('Ok'),
                                                ),
                                              ],
                                            );
                                          },
                                        );

                                        context
                                            .pushNamed(HomenewWidget.routeName);

                                        FFAppState().LOANYE = '';
                                        FFAppState().shanraseed =
                                            ShahnraseedStruct();
                                        FFAppState().shahn =
                                            ShahngamesappcardStruct();
                                        FFAppState().loanym = 0.0;
                                        safeSetState(() {});
                                      }
                                    } else {
                                      await showDialog(
                                        context: context,
                                        builder: (alertDialogContext) {
                                          return AlertDialog(
                                            title: Text('رصيدك لا يكفي!'),
                                            content: Text(
                                                'قم بتغذية رصيدك لإكمال العملية.'),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(
                                                    alertDialogContext),
                                                child: Text('موافق'),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    }

                                    safeSetState(() {});
                                  },
                                  text: FFLocalizations.of(context).getText(
                                    'vxeckvrh' /* تأكــــيد العميلة */,
                                  ),
                                  options: FFButtonOptions(
                                    width: double.infinity,
                                    height: 45.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        24.0, 0.0, 24.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: Color(0xFF024F85),
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.plusJakartaSans(
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color: Colors.white,
                                          fontSize: 16.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 3.0,
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                );
                              },
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ].divide(SizedBox(height: 4.0)).addToEnd(SizedBox(height: 12.0)),
            ),
          ),
        ],
      ),
    );
  }
}
