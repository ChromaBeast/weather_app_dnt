import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:user_repository/user_repository.dart';
import 'app.dart';
import 'data/my_data.dart';
import 'firebase_options.dart';

void main() async {
	WidgetsFlutterBinding.ensureInitialized();
	if (API_KEY.isEmpty) {
		throw StateError('Missing weather API key: pass --dart-define=OPENWEATHER_API_KEY=your_key');
	}
	await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
	await Geolocator.requestPermission();
	await Geolocator.getCurrentPosition();
  runApp(MyApp(FirebaseUserRepo()));
}

