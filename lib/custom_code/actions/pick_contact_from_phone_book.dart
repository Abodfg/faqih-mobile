// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:contacts_service_plus/contacts_service_plus.dart';

Future<String> pickContactFromPhoneBook() async {
  try {
    final Contact? contact = await ContactsService.openDeviceContactPicker();

    if (contact != null &&
        contact.phones != null &&
        contact.phones!.isNotEmpty) {
      return contact.phones!.first.value ?? '';
    }

    return '';
  } catch (error) {
    return '';
  }
}
