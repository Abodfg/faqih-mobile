import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';

import '/auth/base_auth_user_provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => RootPageContext.wrap(
        appStateNotifier.loggedIn ? NavBarPage() : StartWidget(),
        errorRoute: state.uri.toString(),
      ),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => RootPageContext.wrap(
            appStateNotifier.loggedIn ? NavBarPage() : StartWidget(),
          ),
        ),
        FFRoute(
          name: StartWidget.routeName,
          path: StartWidget.routePath,
          builder: (context, params) => StartWidget(),
        ),
        FFRoute(
          name: LoginWidget.routeName,
          path: LoginWidget.routePath,
          builder: (context, params) => LoginWidget(),
        ),
        FFRoute(
          name: OnBoardProfileWidget.routeName,
          path: OnBoardProfileWidget.routePath,
          requireAuth: true,
          builder: (context, params) => OnBoardProfileWidget(
            mobile: params.getParam(
              'mobile',
              ParamType.String,
            ),
            email: params.getParam(
              'email',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ForgotPassWidget.routeName,
          path: ForgotPassWidget.routePath,
          builder: (context, params) => ForgotPassWidget(
            email: params.getParam(
              'email',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
            name: ShopWidget.routeName,
            path: ShopWidget.routePath,
            requireAuth: true,
            builder: (context, params) => params.isEmpty
                ? NavBarPage(initialPage: 'shop')
                : NavBarPage(
                    initialPage: 'shop',
                    page: ShopWidget(),
                  )),
        FFRoute(
          name: ProfileEditWidget.routeName,
          path: ProfileEditWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ProfileEditWidget(),
        ),
        FFRoute(
          name: LanguageWidget.routeName,
          path: LanguageWidget.routePath,
          requireAuth: true,
          builder: (context, params) => LanguageWidget(),
        ),
        FFRoute(
          name: SignupWidget.routeName,
          path: SignupWidget.routePath,
          builder: (context, params) => SignupWidget(),
        ),
        FFRoute(
            name: AppsWidget.routeName,
            path: AppsWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: AppsWidget(),
                )),
        FFRoute(
            name: CardWidget.routeName,
            path: CardWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: CardWidget(),
                )),
        FFRoute(
          name: DaitailWidget.routeName,
          path: DaitailWidget.routePath,
          builder: (context, params) => DaitailWidget(
            ducoment: params.getParam<PackagesGamesCardsAppsRow>(
              'ducoment',
              ParamType.SupabaseRow,
            ),
            actiontype: params.getParam(
              'actiontype',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: GamepackageWidget.routeName,
          path: GamepackageWidget.routePath,
          builder: (context, params) => GamepackageWidget(
            name: params.getParam<AppsCardsGamesRow>(
              'name',
              ParamType.SupabaseRow,
            ),
            actiontype: params.getParam(
              'actiontype',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
            name: GamessWidget.routeName,
            path: GamessWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: GamessWidget(),
                )),
        FFRoute(
          name: HomepageWidget.routeName,
          path: HomepageWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'homepage')
              : HomepageWidget(),
        ),
        FFRoute(
          name: SendmonyemenWidget.routeName,
          path: SendmonyemenWidget.routePath,
          builder: (context, params) => SendmonyemenWidget(),
        ),
        FFRoute(
          name: TopuppWidget.routeName,
          path: TopuppWidget.routePath,
          builder: (context, params) => TopuppWidget(),
        ),
        FFRoute(
          name: MahfazaWidget.routeName,
          path: MahfazaWidget.routePath,
          builder: (context, params) => MahfazaWidget(),
        ),
        FFRoute(
          name: TransmonyWidget.routeName,
          path: TransmonyWidget.routePath,
          builder: (context, params) => TransmonyWidget(),
        ),
        FFRoute(
          name: UsdtWidget.routeName,
          path: UsdtWidget.routePath,
          builder: (context, params) => UsdtWidget(),
        ),
        FFRoute(
          name: DoneraseeedWidget.routeName,
          path: DoneraseeedWidget.routePath,
          builder: (context, params) => DoneraseeedWidget(
            sno: params.getParam(
              'sno',
              ParamType.String,
            ),
            numberref: params.getParam(
              'numberref',
              ParamType.int,
            ),
            cost: params.getParam(
              'cost',
              ParamType.double,
            ),
          ),
        ),
        FFRoute(
          name: PincodeWidget.routeName,
          path: PincodeWidget.routePath,
          builder: (context, params) => PincodeWidget(
            phonenumber: params.getParam(
              'phonenumber',
              ParamType.String,
            ),
            pass: params.getParam(
              'pass',
              ParamType.String,
            ),
            repass: params.getParam(
              'repass',
              ParamType.String,
            ),
            mobile: params.getParam(
              'mobile',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: ProceshahnWidget.routeName,
          path: ProceshahnWidget.routePath,
          builder: (context, params) => ProceshahnWidget(),
        ),
        FFRoute(
          name: SenddollarWidget.routeName,
          path: SenddollarWidget.routePath,
          builder: (context, params) => SenddollarWidget(),
        ),
        FFRoute(
          name: SinupmobileWidget.routeName,
          path: SinupmobileWidget.routePath,
          builder: (context, params) => SinupmobileWidget(),
        ),
        FFRoute(
          name: NotificationWidget.routeName,
          path: NotificationWidget.routePath,
          builder: (context, params) => NotificationWidget(),
        ),
        FFRoute(
          name: AddwakeelWidget.routeName,
          path: AddwakeelWidget.routePath,
          builder: (context, params) => AddwakeelWidget(),
        ),
        FFRoute(
          name: DashboardwakeelWidget.routeName,
          path: DashboardwakeelWidget.routePath,
          builder: (context, params) => DashboardwakeelWidget(),
        ),
        FFRoute(
          name: ClintwakeelWidget.routeName,
          path: ClintwakeelWidget.routePath,
          builder: (context, params) => ClintwakeelWidget(
            daitail: params.getParam<ClintFollowAgentRow>(
              'daitail',
              ParamType.SupabaseRow,
            ),
            mobile: params.getParam(
              'mobile',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: AgentdashWidget.routeName,
          path: AgentdashWidget.routePath,
          builder: (context, params) => AgentdashWidget(),
        ),
        FFRoute(
          name: Product3ClothingWidget.routeName,
          path: Product3ClothingWidget.routePath,
          builder: (context, params) => Product3ClothingWidget(
            dait: params.getParam<ProductRow>(
              'dait',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: AgentsWidget.routeName,
          path: AgentsWidget.routePath,
          builder: (context, params) => AgentsWidget(
            daitail: params.getParam<AgentRow>(
              'daitail',
              ParamType.SupabaseRow,
            ),
            mobile: params.getParam(
              'mobile',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
            name: HomenewWidget.routeName,
            path: HomenewWidget.routePath,
            requireAuth: true,
            builder: (context, params) => params.isEmpty
                ? NavBarPage(initialPage: 'homenew')
                : NavBarPage(
                    initialPage: 'homenew',
                    page: HomenewWidget(
                      active: params.getParam<FaqihMobileRow>(
                        'active',
                        ParamType.SupabaseRow,
                      ),
                    ),
                  )),
        FFRoute(
            name: ProofileWidget.routeName,
            path: ProofileWidget.routePath,
            builder: (context, params) => params.isEmpty
                ? NavBarPage(initialPage: 'proofile')
                : NavBarPage(
                    initialPage: 'proofile',
                    page: ProofileWidget(),
                  )),
        FFRoute(
          name: RaseedymWidget.routeName,
          path: RaseedymWidget.routePath,
          builder: (context, params) => RaseedymWidget(),
        ),
        FFRoute(
          name: NetworkWidget.routeName,
          path: NetworkWidget.routePath,
          builder: (context, params) => NetworkWidget(),
        ),
        FFRoute(
            name: FilterWidget.routeName,
            path: FilterWidget.routePath,
            builder: (context, params) => params.isEmpty
                ? NavBarPage(initialPage: 'FILTER')
                : NavBarPage(
                    initialPage: 'FILTER',
                    page: FilterWidget(),
                  )),
        FFRoute(
          name: OfappWidget.routeName,
          path: OfappWidget.routePath,
          builder: (context, params) => OfappWidget(),
        ),
        FFRoute(
          name: PrivWidget.routeName,
          path: PrivWidget.routePath,
          builder: (context, params) => PrivWidget(),
        ),
        FFRoute(
          name: Loading0Widget.routeName,
          path: Loading0Widget.routePath,
          builder: (context, params) => Loading0Widget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/start';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Color(0xFF002647),
                  child: Image.asset(
                    'assets/images/Purple_and_Yellow_Smartphone_Sale_Promo_Instagram_Story_(2).png',
                    fit: BoxFit.contain,
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(
        hasTransition: true,
        transitionType: PageTransitionType.scale,
        alignment: Alignment.bottomCenter,
        duration: Duration(milliseconds: 700),
      );
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
