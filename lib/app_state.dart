import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/api_requests/api_manager.dart';
import 'backend/supabase/supabase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _SearchHistory =
          prefs.getStringList('ff_SearchHistory') ?? _SearchHistory;
    });
    _safeInit(() {
      _SyncedContacts = prefs
              .getStringList('ff_SyncedContacts')
              ?.map((x) {
                try {
                  return ContactStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _SyncedContacts;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_NotificationConfiguration')) {
        try {
          final serializedData =
              prefs.getString('ff_NotificationConfiguration') ?? '{}';
          _NotificationConfiguration =
              NotificationConfiguresStruct.fromSerializableMap(
                  jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _ShippingMethod = prefs.getString('ff_ShippingMethod') ?? _ShippingMethod;
    });
    _safeInit(() {
      _PaymentMethod = prefs.getString('ff_PaymentMethod') ?? _PaymentMethod;
    });
    _safeInit(() {
      _rasiid = prefs
              .getStringList('ff_rasiid')
              ?.map((x) {
                try {
                  return RaseedStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _rasiid;
    });
    _safeInit(() {
      _cart = prefs.getStringList('ff_cart') ?? _cart;
    });
    _safeInit(() {
      _name = prefs.getString('ff_name') ?? _name;
    });
    _safeInit(() {
      _mobile = prefs.getString('ff_mobile') ?? _mobile;
    });
    _safeInit(() {
      _secuirty = prefs.getBool('ff_secuirty') ?? _secuirty;
    });
    _safeInit(() {
      _done = prefs.getBool('ff_done') ?? _done;
    });
    _safeInit(() {
      _phone = prefs.getString('ff_phone') ?? _phone;
    });
    _safeInit(() {
      _search = prefs
              .getStringList('ff_search')
              ?.map((x) {
                try {
                  return SearchStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _search;
    });
    _safeInit(() {
      _datesearch = prefs.containsKey('ff_datesearch')
          ? DateTime.fromMillisecondsSinceEpoch(prefs.getInt('ff_datesearch')!)
          : _datesearch;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_user')) {
        try {
          final serializedData = prefs.getString('ff_user') ?? '{}';
          _user = UsersStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _adds = prefs.getStringList('ff_adds') ?? _adds;
    });
    _safeInit(() {
      _activeapp = prefs.getBool('ff_activeapp') ?? _activeapp;
    });
    _safeInit(() {
      _selectedPhoneNumber =
          prefs.getString('ff_selectedPhoneNumber') ?? _selectedPhoneNumber;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _toggle = false;
  bool get toggle => _toggle;
  set toggle(bool value) {
    _toggle = value;
  }

  DefaultsStruct _defaults = DefaultsStruct.fromSerializableMap(jsonDecode(
      '{\"brandName\":\"Evira\",\"brandTagline\":\"Best seller e-com market\",\"avatarDefaultImage\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/netron-e-com-mobile-6rhojr/assets/l260dcr57pr2/user-default.png\",\"imagesDefaultImage\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/netron-e-com-mobile-6rhojr/assets/a105n0zo09d5/images.png\",\"DateOfBirth\":\"Date Of Birth dd/mm/yy\"}'));
  DefaultsStruct get defaults => _defaults;
  set defaults(DefaultsStruct value) {
    _defaults = value;
  }

  void updateDefaultsStruct(Function(DefaultsStruct) updateFn) {
    updateFn(_defaults);
  }

  List<String> _Categories = ['All'];
  List<String> get Categories => _Categories;
  set Categories(List<String> value) {
    _Categories = value;
  }

  void addToCategories(String value) {
    Categories.add(value);
  }

  void removeFromCategories(String value) {
    Categories.remove(value);
  }

  void removeAtIndexFromCategories(int index) {
    Categories.removeAt(index);
  }

  void updateCategoriesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    Categories[index] = updateFn(_Categories[index]);
  }

  void insertAtIndexInCategories(int index, String value) {
    Categories.insert(index, value);
  }

  List<String> _SearchHistory = [
    'يمن موبايل',
    'يو',
    'سبافون',
    'واي',
    'يمن فورجي',
    'برامج',
    'العاب',
    'بطاقات'
  ];
  List<String> get SearchHistory => _SearchHistory;
  set SearchHistory(List<String> value) {
    _SearchHistory = value;
    prefs.setStringList('ff_SearchHistory', value);
  }

  void addToSearchHistory(String value) {
    SearchHistory.add(value);
    prefs.setStringList('ff_SearchHistory', _SearchHistory);
  }

  void removeFromSearchHistory(String value) {
    SearchHistory.remove(value);
    prefs.setStringList('ff_SearchHistory', _SearchHistory);
  }

  void removeAtIndexFromSearchHistory(int index) {
    SearchHistory.removeAt(index);
    prefs.setStringList('ff_SearchHistory', _SearchHistory);
  }

  void updateSearchHistoryAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    SearchHistory[index] = updateFn(_SearchHistory[index]);
    prefs.setStringList('ff_SearchHistory', _SearchHistory);
  }

  void insertAtIndexInSearchHistory(int index, String value) {
    SearchHistory.insert(index, value);
    prefs.setStringList('ff_SearchHistory', _SearchHistory);
  }

  List<ContactStruct> _SyncedContacts = [
    ContactStruct.fromSerializableMap(jsonDecode(
        '{\"name\":\"الفقية موبايل\",\"phone\":\"783380906\",\"shortName\":\"SM\",\"invited\":\"true\"}')),
    ContactStruct.fromSerializableMap(jsonDecode(
        '{\"name\":\"OG CODE\",\"phone\":\"730371003\",\"shortName\":\"OG\",\"invited\":\"true\"}'))
  ];
  List<ContactStruct> get SyncedContacts => _SyncedContacts;
  set SyncedContacts(List<ContactStruct> value) {
    _SyncedContacts = value;
    prefs.setStringList(
        'ff_SyncedContacts', value.map((x) => x.serialize()).toList());
  }

  void addToSyncedContacts(ContactStruct value) {
    SyncedContacts.add(value);
    prefs.setStringList('ff_SyncedContacts',
        _SyncedContacts.map((x) => x.serialize()).toList());
  }

  void removeFromSyncedContacts(ContactStruct value) {
    SyncedContacts.remove(value);
    prefs.setStringList('ff_SyncedContacts',
        _SyncedContacts.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromSyncedContacts(int index) {
    SyncedContacts.removeAt(index);
    prefs.setStringList('ff_SyncedContacts',
        _SyncedContacts.map((x) => x.serialize()).toList());
  }

  void updateSyncedContactsAtIndex(
    int index,
    ContactStruct Function(ContactStruct) updateFn,
  ) {
    SyncedContacts[index] = updateFn(_SyncedContacts[index]);
    prefs.setStringList('ff_SyncedContacts',
        _SyncedContacts.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInSyncedContacts(int index, ContactStruct value) {
    SyncedContacts.insert(index, value);
    prefs.setStringList('ff_SyncedContacts',
        _SyncedContacts.map((x) => x.serialize()).toList());
  }

  String _HomePagePath = '';
  String get HomePagePath => _HomePagePath;
  set HomePagePath(String value) {
    _HomePagePath = value;
  }

  NotificationConfiguresStruct _NotificationConfiguration =
      NotificationConfiguresStruct.fromSerializableMap(jsonDecode(
          '{\"EnableNotification\":\"true\",\"Sound\":\"true\",\"Vibrate\":\"false\",\"SpecialOffers\":\"true\",\"PromoDiscount\":\"true\",\"Cashback\":\"true\",\"NewServices\":\"true\"}'));
  NotificationConfiguresStruct get NotificationConfiguration =>
      _NotificationConfiguration;
  set NotificationConfiguration(NotificationConfiguresStruct value) {
    _NotificationConfiguration = value;
    prefs.setString('ff_NotificationConfiguration', value.serialize());
  }

  void updateNotificationConfigurationStruct(
      Function(NotificationConfiguresStruct) updateFn) {
    updateFn(_NotificationConfiguration);
    prefs.setString(
        'ff_NotificationConfiguration', _NotificationConfiguration.serialize());
  }

  String _ShippingMethod = 'International';
  String get ShippingMethod => _ShippingMethod;
  set ShippingMethod(String value) {
    _ShippingMethod = value;
    prefs.setString('ff_ShippingMethod', value);
  }

  String _PaymentMethod = 'E-Wallet';
  String get PaymentMethod => _PaymentMethod;
  set PaymentMethod(String value) {
    _PaymentMethod = value;
    prefs.setString('ff_PaymentMethod', value);
  }

  List<dynamic> _SHOWDATA = [];
  List<dynamic> get SHOWDATA => _SHOWDATA;
  set SHOWDATA(List<dynamic> value) {
    _SHOWDATA = value;
  }

  void addToSHOWDATA(dynamic value) {
    SHOWDATA.add(value);
  }

  void removeFromSHOWDATA(dynamic value) {
    SHOWDATA.remove(value);
  }

  void removeAtIndexFromSHOWDATA(int index) {
    SHOWDATA.removeAt(index);
  }

  void updateSHOWDATAAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    SHOWDATA[index] = updateFn(_SHOWDATA[index]);
  }

  void insertAtIndexInSHOWDATA(int index, dynamic value) {
    SHOWDATA.insert(index, value);
  }

  String _ordernumber = '';
  String get ordernumber => _ordernumber;
  set ordernumber(String value) {
    _ordernumber = value;
  }

  List<RaseedStruct> _rasiid = [
    RaseedStruct.fromSerializableMap(jsonDecode(
        '{\"name\":\"yemen mobile\",\"number\":\"77\",\"image\":\"https://picsum.photos/seed/541/600\"}')),
    RaseedStruct.fromSerializableMap(jsonDecode(
        '{\"name\":\"YOU\",\"number\":\"73\",\"image\":\"https://picsum.photos/seed/150/600\"}'))
  ];
  List<RaseedStruct> get rasiid => _rasiid;
  set rasiid(List<RaseedStruct> value) {
    _rasiid = value;
    prefs.setStringList('ff_rasiid', value.map((x) => x.serialize()).toList());
  }

  void addToRasiid(RaseedStruct value) {
    rasiid.add(value);
    prefs.setStringList(
        'ff_rasiid', _rasiid.map((x) => x.serialize()).toList());
  }

  void removeFromRasiid(RaseedStruct value) {
    rasiid.remove(value);
    prefs.setStringList(
        'ff_rasiid', _rasiid.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromRasiid(int index) {
    rasiid.removeAt(index);
    prefs.setStringList(
        'ff_rasiid', _rasiid.map((x) => x.serialize()).toList());
  }

  void updateRasiidAtIndex(
    int index,
    RaseedStruct Function(RaseedStruct) updateFn,
  ) {
    rasiid[index] = updateFn(_rasiid[index]);
    prefs.setStringList(
        'ff_rasiid', _rasiid.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInRasiid(int index, RaseedStruct value) {
    rasiid.insert(index, value);
    prefs.setStringList(
        'ff_rasiid', _rasiid.map((x) => x.serialize()).toList());
  }

  RaseedStruct _YEMENMOB = RaseedStruct.fromSerializableMap(
      jsonDecode('{\"name\":\"YEMEN MOBILE\",\"number\":\"77\"}'));
  RaseedStruct get YEMENMOB => _YEMENMOB;
  set YEMENMOB(RaseedStruct value) {
    _YEMENMOB = value;
  }

  void updateYEMENMOBStruct(Function(RaseedStruct) updateFn) {
    updateFn(_YEMENMOB);
  }

  ColorStruct _color = ColorStruct.fromSerializableMap(
      jsonDecode('{\"waite\":\"#39d2c0\",\"red\":\"#bf0707\"}'));
  ColorStruct get color => _color;
  set color(ColorStruct value) {
    _color = value;
  }

  void updateColorStruct(Function(ColorStruct) updateFn) {
    updateFn(_color);
  }

  List<String> _LOAN = ['\"{\\\"loanStatus\\\":1}\"'];
  List<String> get LOAN => _LOAN;
  set LOAN(List<String> value) {
    _LOAN = value;
  }

  void addToLOAN(String value) {
    LOAN.add(value);
  }

  void removeFromLOAN(String value) {
    LOAN.remove(value);
  }

  void removeAtIndexFromLOAN(int index) {
    LOAN.removeAt(index);
  }

  void updateLOANAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    LOAN[index] = updateFn(_LOAN[index]);
  }

  void insertAtIndexInLOAN(int index, String value) {
    LOAN.insert(index, value);
  }

  String _fcmToken = '';
  String get fcmToken => _fcmToken;
  set fcmToken(String value) {
    _fcmToken = value;
  }

  List<String> _cart = [];
  List<String> get cart => _cart;
  set cart(List<String> value) {
    _cart = value;
    prefs.setStringList('ff_cart', value);
  }

  void addToCart(String value) {
    cart.add(value);
    prefs.setStringList('ff_cart', _cart);
  }

  void removeFromCart(String value) {
    cart.remove(value);
    prefs.setStringList('ff_cart', _cart);
  }

  void removeAtIndexFromCart(int index) {
    cart.removeAt(index);
    prefs.setStringList('ff_cart', _cart);
  }

  void updateCartAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    cart[index] = updateFn(_cart[index]);
    prefs.setStringList('ff_cart', _cart);
  }

  void insertAtIndexInCart(int index, String value) {
    cart.insert(index, value);
    prefs.setStringList('ff_cart', _cart);
  }

  String _name = '';
  String get name => _name;
  set name(String value) {
    _name = value;
    prefs.setString('ff_name', value);
  }

  String _mobile = '';
  String get mobile => _mobile;
  set mobile(String value) {
    _mobile = value;
    prefs.setString('ff_mobile', value);
  }

  bool _secuirty = false;
  bool get secuirty => _secuirty;
  set secuirty(bool value) {
    _secuirty = value;
    prefs.setBool('ff_secuirty', value);
  }

  bool _Internet = true;
  bool get Internet => _Internet;
  set Internet(bool value) {
    _Internet = value;
  }

  int _status = 0;
  int get status => _status;
  set status(int value) {
    _status = value;
  }

  ShahnraseedStruct _shanraseed = ShahnraseedStruct();
  ShahnraseedStruct get shanraseed => _shanraseed;
  set shanraseed(ShahnraseedStruct value) {
    _shanraseed = value;
  }

  void updateShanraseedStruct(Function(ShahnraseedStruct) updateFn) {
    updateFn(_shanraseed);
  }

  double _loanym = 0.0;
  double get loanym => _loanym;
  set loanym(double value) {
    _loanym = value;
  }

  bool _done = false;
  bool get done => _done;
  set done(bool value) {
    _done = value;
    prefs.setBool('ff_done', value);
  }

  String _phone = '';
  String get phone => _phone;
  set phone(String value) {
    _phone = value;
    prefs.setString('ff_phone', value);
  }

  List<SearchStruct> _search = [];
  List<SearchStruct> get search => _search;
  set search(List<SearchStruct> value) {
    _search = value;
    prefs.setStringList('ff_search', value.map((x) => x.serialize()).toList());
  }

  void addToSearch(SearchStruct value) {
    search.add(value);
    prefs.setStringList(
        'ff_search', _search.map((x) => x.serialize()).toList());
  }

  void removeFromSearch(SearchStruct value) {
    search.remove(value);
    prefs.setStringList(
        'ff_search', _search.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromSearch(int index) {
    search.removeAt(index);
    prefs.setStringList(
        'ff_search', _search.map((x) => x.serialize()).toList());
  }

  void updateSearchAtIndex(
    int index,
    SearchStruct Function(SearchStruct) updateFn,
  ) {
    search[index] = updateFn(_search[index]);
    prefs.setStringList(
        'ff_search', _search.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInSearch(int index, SearchStruct value) {
    search.insert(index, value);
    prefs.setStringList(
        'ff_search', _search.map((x) => x.serialize()).toList());
  }

  DateTime? _datesearch;
  DateTime? get datesearch => _datesearch;
  set datesearch(DateTime? value) {
    _datesearch = value;
    value != null
        ? prefs.setInt('ff_datesearch', value.millisecondsSinceEpoch)
        : prefs.remove('ff_datesearch');
  }

  UsersStruct _user = UsersStruct();
  UsersStruct get user => _user;
  set user(UsersStruct value) {
    _user = value;
    prefs.setString('ff_user', value.serialize());
  }

  void updateUserStruct(Function(UsersStruct) updateFn) {
    updateFn(_user);
    prefs.setString('ff_user', _user.serialize());
  }

  ShahngamesappcardStruct _shahn = ShahngamesappcardStruct();
  ShahngamesappcardStruct get shahn => _shahn;
  set shahn(ShahngamesappcardStruct value) {
    _shahn = value;
  }

  void updateShahnStruct(Function(ShahngamesappcardStruct) updateFn) {
    updateFn(_shahn);
  }

  List<String> _adds = [];
  List<String> get adds => _adds;
  set adds(List<String> value) {
    _adds = value;
    prefs.setStringList('ff_adds', value);
  }

  void addToAdds(String value) {
    adds.add(value);
    prefs.setStringList('ff_adds', _adds);
  }

  void removeFromAdds(String value) {
    adds.remove(value);
    prefs.setStringList('ff_adds', _adds);
  }

  void removeAtIndexFromAdds(int index) {
    adds.removeAt(index);
    prefs.setStringList('ff_adds', _adds);
  }

  void updateAddsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    adds[index] = updateFn(_adds[index]);
    prefs.setStringList('ff_adds', _adds);
  }

  void insertAtIndexInAdds(int index, String value) {
    adds.insert(index, value);
    prefs.setStringList('ff_adds', _adds);
  }

  bool _activeapp = true;
  bool get activeapp => _activeapp;
  set activeapp(bool value) {
    _activeapp = value;
    prefs.setBool('ff_activeapp', value);
  }

  int _API = 0;
  int get API => _API;
  set API(int value) {
    _API = value;
  }

  String _LOANYE = '';
  String get LOANYE => _LOANYE;
  set LOANYE(String value) {
    _LOANYE = value;
  }

  String _selectedPhoneNumber = '';
  String get selectedPhoneNumber => _selectedPhoneNumber;
  set selectedPhoneNumber(String value) {
    _selectedPhoneNumber = value;
    prefs.setString('ff_selectedPhoneNumber', value);
  }

  int _refrence = 0;
  int get refrence => _refrence;
  set refrence(int value) {
    _refrence = value;
  }

  ApiStruct _api2 = ApiStruct();
  ApiStruct get api2 => _api2;
  set api2(ApiStruct value) {
    _api2 = value;
  }

  void updateApi2Struct(Function(ApiStruct) updateFn) {
    updateFn(_api2);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
