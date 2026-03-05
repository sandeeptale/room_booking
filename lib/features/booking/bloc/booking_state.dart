import 'package:equatable/equatable.dart';
import 'package:room_book/data/models/booking_model.dart';

abstract class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object?> get props => [];
}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingAvailabilityResult extends BookingState {
  final bool isAvailable;

  const BookingAvailabilityResult(this.isAvailable);

  @override
  List<Object?> get props => [isAvailable];
}

class BookingSuccess extends BookingState {
  final BookingModel booking;

  const BookingSuccess(this.booking);

  @override
  List<Object?> get props => [booking];
}

class BookingError extends BookingState {
  final String message;

  const BookingError(this.message);

  @override
  List<Object?> get props => [message];
}
