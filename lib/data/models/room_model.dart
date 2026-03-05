import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'room_model.g.dart';

@HiveType(typeId: 0)
class RoomModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final double pricePerNight;

  @HiveField(4)
  final String imageUrl;

  @HiveField(5)
  final int capacity;

  @HiveField(6)
  final double rating;

  @HiveField(7)
  final List<String> amenities;

  const RoomModel({
    required this.id,
    required this.title,
    required this.description,
    required this.pricePerNight,
    required this.imageUrl,
    required this.capacity,
    required this.rating,
    required this.amenities,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    pricePerNight,
    imageUrl,
    capacity,
    rating,
    amenities,
  ];

  // Helper method to generate dummy data
  static List<RoomModel> get dummyRooms => [
    const RoomModel(
      id: '1',
      title: 'Ocean View Suite',
      description: 'A luxurious suite with a breathtaking view of the ocean. Features a king-size bed, private balcony, and a modern bathroom with a jacuzzi.',
      pricePerNight: 250.0,
      imageUrl: 'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
      capacity: 2,
      rating: 4.8,
      amenities: ['Wi-Fi', 'TV', 'Air Conditioning', 'Ocean View', 'Balcony', 'Room Service'],
    ),
    const RoomModel(
      id: '2',
      title: 'Mountain Retreat Cabin',
      description: 'Cozy cabin nestled in the mountains. Perfect for a weekend getaway. Includes a fireplace, fully equipped kitchen, and hiking trail access.',
      pricePerNight: 150.0,
      imageUrl: 'https://images.unsplash.com/photo-1618773928121-c32242e63f39?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
      capacity: 4,
      rating: 4.6,
      amenities: ['Wi-Fi', 'Fireplace', 'Kitchen', 'Mountain View', 'Heating'],
    ),
    const RoomModel(
      id: '3',
      title: 'City Center Studio',
      description: 'Modern studio apartment right in the heart of the city. Walking distance to major attractions, restaurants, and nightlife.',
      pricePerNight: 120.0,
      imageUrl: 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
      capacity: 2,
      rating: 4.5,
      amenities: ['Wi-Fi', 'TV', 'Air Conditioning', 'Kitchenette', 'City View'],
    ),
    const RoomModel(
      id: '4',
      title: 'Luxury Villa with Pool',
      description: 'Expansive private villa featuring a large swimming pool, outdoor BBQ area, and multiple bedrooms. Ideal for family vacations or group trips.',
      pricePerNight: 550.0,
      imageUrl: 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
      capacity: 8,
      rating: 4.9,
      amenities: ['Wi-Fi', 'Private Pool', 'BBQ Grill', 'Kitchen', 'Air Conditioning', 'Parking'],
    ),
    const RoomModel(
      id: '5',
      title: 'Minimalist Boutique Room',
      description: 'A beautifully designed minimalist room in a boutique hotel. Focuses on comfort and aesthetics, offering a tranquil environment.',
      pricePerNight: 180.0,
      imageUrl: 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
      capacity: 2,
      rating: 4.7,
      amenities: ['Wi-Fi', 'TV', 'Air Conditioning', 'Room Service', 'Mini Fridge'],
    ),
    const RoomModel(
      id: '6',
      title: 'Family Suite',
      description: 'Spacious suite designed for families. Includes a master bedroom, a separate sleeping area for kids, and child-friendly amenities.',
      pricePerNight: 220.0,
      imageUrl: 'https://images.unsplash.com/photo-1596394516093-501ba68a0ba6?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
      capacity: 5,
      rating: 4.6,
      amenities: ['Wi-Fi', 'TV', 'Air Conditioning', 'Kitchenette', 'Connecting Rooms'],
    ),
  ];
}
