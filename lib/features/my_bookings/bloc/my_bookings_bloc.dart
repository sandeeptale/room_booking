import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:room_book/data/repositories/booking_repository.dart';
import 'package:room_book/features/my_bookings/bloc/my_bookings_event.dart';
import 'package:room_book/features/my_bookings/bloc/my_bookings_state.dart';

class MyBookingsBloc extends Bloc<MyBookingsEvent, MyBookingsState> {
  final BookingRepository bookingRepository;

  MyBookingsBloc({required this.bookingRepository}) : super(MyBookingsInitial()) {
    on<FetchMyBookings>(_onFetchMyBookings);
    on<CancelBookingEvent>(_onCancelBooking);
  }

  Future<void> _onFetchMyBookings(
      FetchMyBookings event, Emitter<MyBookingsState> emit) async {
    emit(MyBookingsLoading());
    try {
      final bookings = await bookingRepository.getUserBookings(event.userId);
      emit(MyBookingsLoaded(bookings));
    } catch (e) {
      emit(MyBookingsError('Failed to load bookings.'));
    }
  }

  Future<void> _onCancelBooking(
      CancelBookingEvent event, Emitter<MyBookingsState> emit) async {
    try {
      await bookingRepository.cancelBooking(event.bookingId);
      // Re-fetch bookings after cancelling
      add(FetchMyBookings(event.userId));
    } catch (e) {
      emit(MyBookingsError('Failed to cancel booking.'));
    }
  }
}
