import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:room_book/app.dart';
import 'package:room_book/data/models/booking_model.dart';
import 'package:room_book/data/models/room_model.dart';
import 'package:room_book/data/repositories/auth_repository.dart';
import 'package:room_book/data/repositories/booking_repository.dart';
import 'package:room_book/data/repositories/room_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize Data Storage
  await Hive.initFlutter();
  
  // Register Adapters if not already registered
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(RoomModelAdapter());
  }
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(BookingModelAdapter());
  }

  // Initialize Repositories
  final authRepository = AuthRepository();
  final roomRepository = RoomRepository();
  final bookingRepository = BookingRepository();

  // Initialize local db boxes
  await roomRepository.init();
  await bookingRepository.init();

  runApp(RoomBookApp(
    authRepository: authRepository,
    roomRepository: roomRepository,
    bookingRepository: bookingRepository,
  ));
}
