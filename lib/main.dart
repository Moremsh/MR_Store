import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app.dart';
import 'data/repositories/auth/auth_repository.dart';
import 'firebase_options.dart';

Future<void> main() async {

  final WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await Supabase.initialize(
      url: 'https://wbqnashbltntwqosrnnx.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndicW5hc2hibHRudHdxb3Nybm54Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjU4MjM3OTAsImV4cCI6MjA4MTM5OTc5MH0.HTCE2Kdxyn0-xtyEB2BnXrKJKq5beeSJLBVOtrAYl20'
  );
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform,).then(
    (FirebaseApp value) => Get.put(AuthRepository())
  );
  runApp(const MyApp());
}
