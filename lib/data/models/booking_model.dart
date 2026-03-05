import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'package:room_book/data/models/room_model.dart';

part 'booking_model.g.dart';

@HiveType(typeId: 1)
class BookingModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final RoomModel room;

  @HiveField(2)
  final DateTime checkInDate;

  @HiveField(3)
  final DateTime checkOutDate;

  @HiveField(4)
  final double totalAmount;

  @HiveField(5)
  final DateTime bookingDate;

  @HiveField(6)
  final String userId;
  
  @HiveField(7)
  final String status; // 'confirmed', 'cancelled', 'completed'

  const BookingModel({
    required this.id,
    required this.room,
    required this.checkInDate,
    required this.checkOutDate,
    required this.totalAmount,
    required this.bookingDate,
    required this.userId,
    this.status = 'confirmed',
  });

  int get numberOfNights {
    return checkOutDate.difference(checkInDate).inDays;
  }

  @override
  List<Object?> get props => [
    id,
    room,
    checkInDate,
    checkOutDate,
    totalAmount,
    bookingDate,
    userId,
    status,
  ];
}
