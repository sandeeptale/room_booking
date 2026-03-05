import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:room_book/core/constants/app_strings.dart';
import 'package:room_book/core/router/app_router.dart';
import 'package:room_book/core/theme/app_theme.dart';
import 'package:room_book/data/repositories/auth_repository.dart';
import 'package:room_book/data/repositories/booking_repository.dart';
import 'package:room_book/data/repositories/room_repository.dart';
import 'package:room_book/features/auth/bloc/auth_bloc.dart';
import 'package:room_book/features/auth/bloc/auth_event.dart';
import 'package:room_book/features/auth/bloc/auth_state.dart';
import 'package:room_book/features/booking/bloc/booking_bloc.dart';
import 'package:room_book/features/dashboard/bloc/room_bloc.dart';
import 'package:room_book/features/my_bookings/bloc/my_bookings_bloc.dart';
import 'package:room_book/features/auth/screens/login_screen.dart';
import 'package:room_book/features/dashboard/screens/dashboard_screen.dart';

class RoomBookApp extends StatelessWidget {
  final AuthRepository authRepository;
  final RoomRepository roomRepository;
  final BookingRepository bookingRepository;

  const RoomBookApp({
    Key? key,
    required this.authRepository,
    required this.roomRepository,
    required this.bookingRepository,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider.value(value: roomRepository),
        RepositoryProvider.value(value: bookingRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(authRepository: authRepository)
              ..add(AuthCheckRequested()),
          ),
          BlocProvider(
            create: (context) => RoomBloc(roomRepository: roomRepository),
          ),
          BlocProvider(
            create: (context) => BookingBloc(bookingRepository: bookingRepository),
          ),
          BlocProvider(
            create: (context) => MyBookingsBloc(bookingRepository: bookingRepository),
          ),
        ],
        child: MaterialApp(
          title: AppStrings.appName,
          theme: AppTheme.light,
          debugShowCheckedModeBanner: false,
          onGenerateRoute: AppRouter.onGenerateRoute,
          home: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is AuthAuthenticated) {
                return const DashboardScreen();
              }
              if (state is AuthUnauthenticated || state is AuthError) {
                return const LoginScreen();
              }
              // Loading state
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            },
          ),
        ),
      ),
    );
  }
}
