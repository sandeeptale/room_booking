import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:room_book/core/constants/app_strings.dart';
import 'package:room_book/features/auth/bloc/auth_bloc.dart';
import 'package:room_book/features/auth/bloc/auth_state.dart';
import 'package:room_book/features/my_bookings/bloc/my_bookings_bloc.dart';
import 'package:room_book/features/my_bookings/bloc/my_bookings_event.dart';
import 'package:room_book/features/my_bookings/bloc/my_bookings_state.dart';
import 'package:room_book/widgets/booking_card.dart';
import 'package:room_book/widgets/empty_state_widget.dart';
import 'package:room_book/widgets/loading_widget.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({Key? key}) : super(key: key);

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  @override
  void initState() {
    super.initState();
    _fetchBookings();
  }

  void _fetchBookings() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<MyBookingsBloc>().add(FetchMyBookings(authState.user.id));
    }
  }

  void _cancelBooking(String bookingId, String userId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Booking'),
        content: const Text('Are you sure you want to cancel this booking? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<MyBookingsBloc>().add(CancelBookingEvent(bookingId, userId));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.myBookings),
      ),
      body: BlocBuilder<MyBookingsBloc, MyBookingsState>(
        builder: (context, state) {
          if (state is MyBookingsLoading) {
            return const LoadingWidget();
          } else if (state is MyBookingsError) {
            return EmptyStateWidget(
              icon: Icons.error_outline,
              title: 'Oops!',
              subtitle: state.message,
              buttonText: AppStrings.retry,
              onButtonPressed: _fetchBookings,
            );
          } else if (state is MyBookingsLoaded) {
            if (state.bookings.isEmpty) {
              return const EmptyStateWidget(
                icon: Icons.event_busy,
                title: AppStrings.noBookings,
                subtitle: AppStrings.noBookingsSubtitle,
              );
            }

            return RefreshIndicator(
              onRefresh: () async => _fetchBookings(),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.bookings.length,
                itemBuilder: (context, index) {
                  final booking = state.bookings[index];
                  return BookingCard(
                    booking: booking,
                    onCancel: () => _cancelBooking(booking.id, booking.userId),
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
