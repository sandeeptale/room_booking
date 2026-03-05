import 'package:room_book/data/models/room_model.dart';

abstract class BookingEvent {}

class CheckAvailabilityEvent extends BookingEvent {
  final String roomId;
  final DateTime checkIn;
  final DateTime checkOut;

  CheckAvailabilityEvent({
    required this.roomId,
    required this.checkIn,
    required this.checkOut,
  });
}

class CreateBookingEvent extends BookingEvent {
  final RoomModel room;
  final DateTime checkIn;
  final DateTime checkOut;
  final double totalAmount;
  final String userId;

  CreateBookingEvent({
    required this.room,
    required this.checkIn,
    required this.checkOut,
    required this.totalAmount,
    required this.userId,
  });
}
