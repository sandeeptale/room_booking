abstract class MyBookingsEvent {}

class FetchMyBookings extends MyBookingsEvent {
  final String userId;

  FetchMyBookings(this.userId);
}

class CancelBookingEvent extends MyBookingsEvent {
  final String bookingId;
  final String userId;

  CancelBookingEvent(this.bookingId, this.userId);
}
