abstract class RoomEvent {}

class FetchRooms extends RoomEvent {}

class SearchRooms extends RoomEvent {
  final String query;
  SearchRooms(this.query);
}
