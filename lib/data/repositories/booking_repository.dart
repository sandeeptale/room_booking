import 'package:hive_flutter/hive_flutter.dart';
import 'package:room_book/data/models/booking_model.dart';
import 'package:uuid/uuid.dart';

class BookingRepository {
  static const String _bookingBoxName = 'bookings_box';

  Future<void> init() async {
    if (!Hive.isBoxOpen(_bookingBoxName)) {
      await Hive.openBox<BookingModel>(_bookingBoxName);
    }
  }

  Future<List<BookingModel>> getUserBookings(String userId) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    
    final box = Hive.box<BookingModel>(_bookingBoxName);
    return box.values.where((booking) => booking.userId == userId).toList()
      ..sort((a, b) => b.bookingDate.compareTo(a.bookingDate)); // Newest first
  }

  Future<BookingModel> createBooking(BookingModel booking) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Generate an ID if it doesn't have one (if it's empty string)
    final newId = const Uuid().v4();
    final newBooking = BookingModel(
      id: newId,
      room: booking.room,
      checkInDate: booking.checkInDate,
      checkOutDate: booking.checkOutDate,
      totalAmount: booking.totalAmount,
      bookingDate: DateTime.now(),
      userId: booking.userId,
    );

    final box = Hive.box<BookingModel>(_bookingBoxName);
    await box.put(newId, newBooking);
    
    return newBooking;
  }

  Future<bool> checkAvailability(String roomId, DateTime checkIn, DateTime checkOut) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    final box = Hive.box<BookingModel>(_bookingBoxName);
    final allBookings = box.values.where((b) => b.room.id == roomId && b.status != 'cancelled').toList();
    
    // Check for date overlaps
    for (var booking in allBookings) {
      // Overlap condition:
      // A (new) starts before B (existing) ends AND A (new) ends after B (existing) starts
      if (checkIn.isBefore(booking.checkOutDate) && checkOut.isAfter(booking.checkInDate)) {
        return false; // Dates overlap, not available
      }
    }
    
    return true; // Available
  }

  Future<void> cancelBooking(String bookingId) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    final box = Hive.box<BookingModel>(_bookingBoxName);
    final booking = box.get(bookingId);
    
    if (booking != null) {
      final cancelledBooking = BookingModel(
        id: booking.id,
        room: booking.room,
        checkInDate: booking.checkInDate,
        checkOutDate: booking.checkOutDate,
        totalAmount: booking.totalAmount,
        bookingDate: booking.bookingDate,
        userId: booking.userId,
        status: 'cancelled',
      );
      
      await box.put(bookingId, cancelledBooking);
    }
  }
}
