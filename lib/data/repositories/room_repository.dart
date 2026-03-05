import 'package:hive_flutter/hive_flutter.dart';
import 'package:room_book/data/models/room_model.dart';

class RoomRepository {
  static const String _roomBoxName = 'rooms_box';

  Future<void> init() async {
    if (!Hive.isBoxOpen(_roomBoxName)) {
      await Hive.openBox<RoomModel>(_roomBoxName);
    }
    
    // Seed initial data if box is empty
    final box = Hive.box<RoomModel>(_roomBoxName);
    if (box.isEmpty) {
      for (var room in RoomModel.dummyRooms) {
        await box.put(room.id, room);
      }
    }
  }

  Future<List<RoomModel>> getRooms() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    
    final box = Hive.box<RoomModel>(_roomBoxName);
    return box.values.toList();
  }

  Future<RoomModel?> getRoomById(String id) async {
    final box = Hive.box<RoomModel>(_roomBoxName);
    return box.get(id);
  }

  Future<List<RoomModel>> searchRooms(String query) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final box = Hive.box<RoomModel>(_roomBoxName);
    final allRooms = box.values.toList();
    
    if (query.isEmpty) return allRooms;
    
    return allRooms.where((room) {
      return room.title.toLowerCase().contains(query.toLowerCase()) ||
             room.description.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }
}
