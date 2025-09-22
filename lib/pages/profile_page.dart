// import 'package:flutter/material.dart';
// import 'package:classproject/auth/auth_service.dart';
// import 'package:classproject/pages/welcome_page.dart';

// class ProfilePage extends StatelessWidget {
//   const ProfilePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final authService = AuthService();
//     final name = authService.getCurrentUserName() ?? "No Name";
//     final email = authService.getCurrentUserEmail() ?? "No Email";

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("My Profile"),
//         centerTitle: true,
//         backgroundColor: const Color(0xFF39685B),
//         actions: [
//           IconButton(
//             onPressed: () async {
//               await authService.signOut();
//               if (context.mounted) {
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(builder: (_) => const WelcomePage()),
//                   (route) => false,
//                 );
//               }
//             },
//             icon: const Icon(Icons.logout, color: Colors.white),
//           ),
//         ],
//       ),
//       body: Center(
//         child: Card(
//           elevation: 5,
//           margin: const EdgeInsets.all(20),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(24.0),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const CircleAvatar(
//                   radius: 50,
//                   backgroundColor: Color(0xFF39685B),
//                   child: Icon(Icons.person, size: 60, color: Colors.white),
//                 ),
//                 const SizedBox(height: 20),
//                 Text(
//                   name,
//                   style: const TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF39685B),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Text(
//                   email,
//                   style: const TextStyle(fontSize: 16, color: Colors.black54),
//                 ),
//                 const SizedBox(height: 30),
//                 ElevatedButton.icon(
//                   onPressed: () async {
//                     await authService.signOut();
//                     if (context.mounted) {
//                       Navigator.pushAndRemoveUntil(
//                         context,
//                         MaterialPageRoute(builder: (_) => const WelcomePage()),
//                         (route) => false,
//                       );
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF39685B),
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 24, vertical: 12),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                   ),
//                   icon: const Icon(Icons.logout),
//                   label: const Text("Logout"),
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:classproject/auth/auth_service.dart';
import 'package:classproject/pages/welcome_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final name = authService.getCurrentUserName() ?? "Guest User";
    final email = authService.getCurrentUserEmail() ?? "No Email";

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        centerTitle: true,
        backgroundColor: const Color(0xFF39685B),
        actions: [
          IconButton(
            onPressed: () async {
              await authService.signOut();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const WelcomePage()),
                  (route) => false,
                );
              }
            },
            icon: const Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),

          // Avatar
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundColor: const Color(0xFF39685B),
              child: const Icon(Icons.person, size: 70, color: Colors.white),
            ),
          ),
          const SizedBox(height: 20),

          // Name
          Center(
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF39685B),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Email
          Center(
            child: Text(
              email,
              style: const TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ),
          const SizedBox(height: 30),

          // Profile Options
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 3,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.edit, color: Color(0xFF39685B)),
                  title: const Text("Edit Profile"),
                  subtitle: const Text("Update your name and details"),
                  onTap: () {
                    // TODO: Navigate to Edit Profile Page
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.security, color: Color(0xFF39685B)),
                  title: const Text("Change Password"),
                  subtitle: const Text("Update your account password"),
                  onTap: () {
                    // TODO: Add change password functionality
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info, color: Color(0xFF39685B)),
                  title: const Text("About App"),
                  subtitle: const Text("Learn more about this project"),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: "Phonex",
                      applicationVersion: "1.0.0",
                      applicationIcon: const Icon(Icons.phone_android),
                      children: [
                        const Text("This app is a contact manager built with Flutter & Supabase."),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Logout Button
          Center(
            child: ElevatedButton.icon(
              onPressed: () async {
                await authService.signOut();
                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const WelcomePage()),
                    (route) => false,
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF39685B),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
            ),
          ),
        ],
      ),
    );
  }
}
