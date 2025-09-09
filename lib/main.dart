import 'dart:async';

import 'package:almottaheda/core/api/api-keys.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:hive_flutter/adapters.dart';

import '/core/services/local_database/database_helper.dart';
import '/core/services/notifications/notification_service.dart';
import '/firebase_options.dart';
import 'app.dart';
import 'core/services/bloc_observer/bloc_observer.dart';
import 'injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ServiceLocator.init();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      systemNavigationBarColor: Color(0xffFFFFFF),
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarColor: Colors.transparent, // Transparent status bar
      statusBarBrightness: Brightness.light, // for iOS
      statusBarIconBrightness: Brightness.dark, // for Android
    ),
  );

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  //   DeviceOrientation.portraitDown,
  // ]);
  //getData();
  Bloc.observer = AppBlocObserver();
  dioConsumer.updateDeviceTypeHeader();
  NotificationService.instance.initialize();
  await Hive.initFlutter();
  await DBHelper.initDB();
  Stripe.publishableKey = ApiKeys.publishKey;
  runApp(const App());
}
//payment intent- amount currency
//init payment- sheet payment intent object
// present payment sheet