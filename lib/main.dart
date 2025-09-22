
import 'package:classproject/pages/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: "https://lplnvjyttoqynerxxjeq.supabase.co",anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxwbG52anl0dG9xeW5lcnh4amVxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTYzNzAzMzIsImV4cCI6MjA3MTk0NjMzMn0.DvIuXOSg_vCgQJFM4YotImRh_b7iw5qJmvvCSLD2V-s");
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomePage(),
    );
  }
}
