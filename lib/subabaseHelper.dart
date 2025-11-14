import 'package:supabase_flutter/supabase_flutter.dart';

class Subabasehelper {
 static Future<void> init() async {
    Supabase.initialize(
      url: "https://mixcizxmrzpppwhprvas.supabase.co",
      anonKey:
          "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1peGNpenhtcnpwcHB3aHBydmFzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjMxNDM2OTcsImV4cCI6MjA3ODcxOTY5N30.xXXBvw0FIU5ELRR_s_x7bEc_lfd-Xq8xucVmUu7wWf4",
    );
  }
}
