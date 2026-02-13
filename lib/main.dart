import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFhbXlsdnh6dWllZHVjcG10bmh0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA5NzgzMjIsImV4cCI6MjA4NjU1NDMyMn0.1OQeSsAmwxTKHQXUNx3az5zZbW1Fgqm24MmZCq1o-7E",
    url: "https://qamylvxzuieducpmtnht.supabase.co",
  );
    

  runApp(const App());
}
