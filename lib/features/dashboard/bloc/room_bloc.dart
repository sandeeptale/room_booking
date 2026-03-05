import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:room_book/data/repositories/room_repository.dart';
import 'package:room_book/features/dashboard/bloc/room_event.dart';
import 'package:room_book/features/dashboard/bloc/room_state.dart';

class RoomBloc extends Bloc<RoomEvent, RoomState> {
  final RoomRepository roomRepository;

  RoomBloc({required this.roomRepository}) : super(RoomInitial()) {
    on<FetchRooms>(_onFetchRooms);
    on<SearchRooms>(_onSearchRooms);
  }

  Future<void> _onFetchRooms(FetchRooms event, Emitter<RoomState> emit) async {
    emit(RoomLoading());
    try {
      final rooms = await roomRepository.getRooms();
      emit(RoomLoaded(rooms));
    } catch (e) {
      emit(RoomError('Failed to load rooms. Please try again.'));
    }
  }

  Future<void> _onSearchRooms(SearchRooms event, Emitter<RoomState> emit) async {
    emit(RoomLoading());
    try {
      final rooms = await roomRepository.searchRooms(event.query);
      emit(RoomLoaded(rooms));
    } catch (e) {
      emit(RoomError('Search failed.'));
    }
  }
}
