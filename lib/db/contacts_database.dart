import 'package:supabase_flutter/supabase_flutter.dart';

class ContactsDatabase {
  final table = Supabase.instance.client.from('contacts');

  // Insert Contact
  Future<void> createContact(String name, String phone, String email) async {
    await table.insert({
      'name': name,
      'phone': phone,
      'email': email,
    });
  }

  // Update Contact
  Future<void> updateContact(dynamic contactId, String name, String phone, String email) async {
    await table.update({
      'name': name,
      'phone': phone,
      'email': email,
    }).eq('id', contactId);
  }

  // Delete Contact
  Future<void> deleteContact(dynamic contactId) async {
    await table.delete().eq('id', contactId);
  }
}


