import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:room_book/core/constants/app_colors.dart';
import 'package:room_book/core/constants/app_strings.dart';
import 'package:room_book/features/auth/bloc/auth_bloc.dart';
import 'package:room_book/features/auth/bloc/auth_event.dart';
import 'package:room_book/features/dashboard/bloc/room_bloc.dart';
import 'package:room_book/features/dashboard/bloc/room_event.dart';
import 'package:room_book/features/dashboard/bloc/room_state.dart';
import 'package:room_book/features/my_bookings/screens/my_bookings_screen.dart';
import 'package:room_book/widgets/empty_state_widget.dart';
import 'package:room_book/widgets/loading_widget.dart';
import 'package:room_book/widgets/room_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<RoomBloc>().add(FetchRooms());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    context.read<RoomBloc>().add(SearchRooms(query));
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.logout),
        content: const Text(AppStrings.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () {
              Navigator.pop(context);
              context.read<AuthBloc>().add(AuthLogoutRequested());
            },
            child: const Text(AppStrings.confirm),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.dashboard),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_outline),
            tooltip: AppStrings.myBookings,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MyBookingsScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: AppStrings.logout,
            onPressed: _logout,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: AppStrings.searchHint,
                prefixIcon: const Icon(Icons.search, color: AppColors.textHint),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: AppColors.textHint),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
              ),
            ),
          ),
          
          // Room List Section
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                _searchController.clear();
                context.read<RoomBloc>().add(FetchRooms());
              },
              child: BlocBuilder<RoomBloc, RoomState>(
                builder: (context, state) {
                  if (state is RoomLoading) {
                    return const LoadingWidget();
                  } else if (state is RoomError) {
                    return EmptyStateWidget(
                      icon: Icons.error_outline,
                      title: 'Oops!',
                      subtitle: state.message,
                      buttonText: AppStrings.retry,
                      onButtonPressed: () {
                        context.read<RoomBloc>().add(FetchRooms());
                      },
                    );
                  } else if (state is RoomLoaded) {
                    if (state.rooms.isEmpty) {
                      return const EmptyStateWidget(
                        icon: Icons.search_off,
                        title: AppStrings.noRoomsFound,
                        subtitle: 'Try adjusting your search criteria',
                      );
                    }
                    
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: state.rooms.length,
                      itemBuilder: (context, index) {
                        return RoomCard(room: state.rooms[index]);
                      },
                    );
                  }
                  
                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
