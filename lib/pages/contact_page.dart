import 'package:flutter/material.dart';
import 'package:classproject/db/contacts_database.dart';
import 'package:classproject/auth/auth_service.dart';
import 'package:classproject/pages/welcome_page.dart';
import 'package:classproject/pages/profile_page.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final contactsDb = ContactsDatabase();
  final authService = AuthService();

  // ✅ Logout function
  void _logout() async {
    await authService.signOut();

    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const WelcomePage()),
      (route) => false,
    );
  }

  // ✅ Add or Edit Contact Dialog
  void _showContactDialog({dynamic contactId, String? name, String? phone, String? email}) {
    _nameController.text = name ?? '';
    _phoneController.text = phone ?? '';
    _emailController.text = email ?? '';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(contactId == null ? "Add New Contact" : "Edit Contact"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: _phoneController, decoration: const InputDecoration(labelText: "Phone")),
            TextField(controller: _emailController, decoration: const InputDecoration(labelText: "Email")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _nameController.clear();
              _phoneController.clear();
              _emailController.clear();
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              try {
                if (contactId == null) {
                  await contactsDb.createContact(
                    _nameController.text,
                    _phoneController.text,
                    _emailController.text,
                  );
                } else {
                  await contactsDb.updateContact(
                    contactId,
                    _nameController.text,
                    _phoneController.text,
                    _emailController.text,
                  );
                }

                if (mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(contactId == null ? "Contact Added" : "Contact Updated")),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
                }
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contacts"),
        centerTitle: true,
        backgroundColor: const Color(0xFF39685B),
        actions: [
          // ✅ Profile button
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },
            icon: const Icon(Icons.person),
          ),
          // ✅ Logout button
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF39685B),
        onPressed: () => _showContactDialog(),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder(
        stream: contactsDb.table.stream(primaryKey: ['id']),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final contacts = snapshot.data!;
          if (contacts.isEmpty) {
            return const Center(
              child: Text(
                "No contacts found.\nTap + to add one!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }
          return ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              final contact = contacts[index];
              final id = contact['id'];
              final name = contact['name'];
              final phone = contact['phone'];
              final email = contact['email'] ?? '';

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("📞 $phone\n✉️ $email"),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () => _showContactDialog(
                          contactId: id,
                          name: name,
                          phone: phone,
                          email: email,
                        ),
                        icon: const Icon(Icons.edit, color: Colors.blue),
                      ),
                      IconButton(
                        onPressed: () async {
                          await contactsDb.deleteContact(id);
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Contact Deleted")),
                            );
                          }
                        },
                        icon: const Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
