import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:room_book/data/models/booking_model.dart';
import 'package:room_book/data/repositories/booking_repository.dart';
import 'package:room_book/features/booking/bloc/booking_event.dart';
import 'package:room_book/features/booking/bloc/booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final BookingRepository bookingRepository;

  BookingBloc({required this.bookingRepository}) : super(BookingInitial()) {
    on<CheckAvailabilityEvent>(_onCheckAvailability);
    on<CreateBookingEvent>(_onCreateBooking);
  }

  Future<void> _onCheckAvailability(
      CheckAvailabilityEvent event, Emitter<BookingState> emit) async {
    emit(BookingLoading());
    try {
      final isAvailable = await bookingRepository.checkAvailability(
        event.roomId,
        event.checkIn,
        event.checkOut,
      );
      emit(BookingAvailabilityResult(isAvailable));
    } catch (e) {
      emit(BookingError('Failed to check availability'));
    }
  }

  Future<void> _onCreateBooking(
      CreateBookingEvent event, Emitter<BookingState> emit) async {
    emit(BookingLoading());
    try {
      // Final availability check before booking
      final isAvailable = await bookingRepository.checkAvailability(
        event.room.id,
        event.checkIn,
        event.checkOut,
      );

      if (!isAvailable) {
        emit(const BookingError('Room is no longer available for these dates'));
        return;
      }

      final booking = await bookingRepository.createBooking(
        BookingModel(
          id: '',
          room: event.room,
          checkInDate: event.checkIn,
          checkOutDate: event.checkOut,
          totalAmount: event.totalAmount,
          bookingDate: DateTime.now(),
          userId: event.userId,
        ),
      );

      emit(BookingSuccess(booking));
    } catch (e) {
      emit(BookingError('Failed to create booking'));
    }
  }
}
