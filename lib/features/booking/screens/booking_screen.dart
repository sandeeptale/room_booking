import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:room_book/core/constants/app_colors.dart';
import 'package:room_book/core/constants/app_strings.dart';
import 'package:room_book/data/models/room_model.dart';
import 'package:room_book/features/auth/bloc/auth_bloc.dart';
import 'package:room_book/features/auth/bloc/auth_state.dart';
import 'package:room_book/features/booking/bloc/booking_bloc.dart';
import 'package:room_book/features/booking/bloc/booking_event.dart';
import 'package:room_book/features/booking/bloc/booking_state.dart';
import 'package:room_book/features/booking/screens/booking_confirmation_screen.dart';
import 'package:room_book/widgets/custom_button.dart';

class BookingScreen extends StatefulWidget {
  final RoomModel room;

  const BookingScreen({Key? key, required this.room}) : super(key: key);

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? _checkInDate;
  DateTime? _checkOutDate;
  final DateFormat _dateFormat = DateFormat('MMM dd, yyyy');

  int get _numberOfNights {
    if (_checkInDate == null || _checkOutDate == null) return 0;
    return _checkOutDate!.difference(_checkInDate!).inDays;
  }

  double get _totalAmount {
    return _numberOfNights * widget.room.pricePerNight;
  }

  Future<void> _selectDate(BuildContext context, bool isCheckIn) async {
    final DateTime initialDate = isCheckIn
        ? (_checkInDate ?? DateTime.now())
        : (_checkOutDate ?? (_checkInDate != null ? _checkInDate!.add(const Duration(days: 1)) : DateTime.now().add(const Duration(days: 1))));
        
    final DateTime firstDate = isCheckIn
        ? DateTime.now()
        : (_checkInDate != null ? _checkInDate!.add(const Duration(days: 1)) : DateTime.now().add(const Duration(days: 1)));

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isCheckIn) {
          _checkInDate = picked;
          // Reset checkout if it's before or same as new checkin
          if (_checkOutDate != null && !_checkOutDate!.isAfter(_checkInDate!)) {
            _checkOutDate = null;
          }
        } else {
          _checkOutDate = picked;
        }
      });
      
      // Check availability automatically when both dates are selected
      if (_checkInDate != null && _checkOutDate != null) {
        context.read<BookingBloc>().add(
          CheckAvailabilityEvent(
            roomId: widget.room.id,
            checkIn: _checkInDate!,
            checkOut: _checkOutDate!,
          ),
        );
      }
    }
  }

  void _onBookPressed(BuildContext context) {
    if (_checkInDate == null || _checkOutDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.selectBothDates)),
      );
      return;
    }
    
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<BookingBloc>().add(
        CreateBookingEvent(
          room: widget.room,
          checkIn: _checkInDate!,
          checkOut: _checkOutDate!,
          totalAmount: _totalAmount,
          userId: authState.user.id,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.bookRoom),
      ),
      body: BlocConsumer<BookingBloc, BookingState>(
        listener: (context, state) {
          if (state is BookingError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
            );
          } else if (state is BookingSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => BookingConfirmationScreen(booking: state.booking),
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is BookingLoading;
          
          bool isAvailable = false;
          bool hasChecked = false;
          
          if (state is BookingAvailabilityResult) {
            isAvailable = state.isAvailable;
            hasChecked = true;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Room Summary Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          widget.room.imageUrl,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const SizedBox(
                            width: 80, height: 80, child: Icon(Icons.error),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.room.title,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '\$${widget.room.pricePerNight.toStringAsFixed(0)} ${AppStrings.perNight}',
                              style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Date Selection
                const Text(
                  'Select Dates',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      child: _buildDateSelector(
                        title: AppStrings.checkIn,
                        date: _checkInDate,
                        onTap: () => _selectDate(context, true),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildDateSelector(
                        title: AppStrings.checkOut,
                        date: _checkOutDate,
                        onTap: () => _selectDate(context, false),
                      ),
                    ),
                  ],
                ),
                
                // Availability Status
                if (hasChecked && !isLoading) ...[
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isAvailable ? AppColors.available.withOpacity(0.1) : AppColors.unavailable.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isAvailable ? Icons.check_circle : Icons.cancel,
                          color: isAvailable ? AppColors.available : AppColors.unavailable,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          isAvailable ? 'Room is available!' : AppStrings.roomUnavailable,
                          style: TextStyle(
                            color: isAvailable ? AppColors.available : AppColors.unavailable,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                
                const SizedBox(height: 32),
                
                // Price Breakdown
                if (_checkInDate != null && _checkOutDate != null) ...[
                  const Text(
                    'Price Breakdown',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('\$${widget.room.pricePerNight.toStringAsFixed(0)} x $_numberOfNights ${_numberOfNights == 1 ? AppStrings.night : AppStrings.nights}'),
                      Text('\$${_totalAmount.toStringAsFixed(2)}'),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0),
                    child: Divider(),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        AppStrings.totalAmount,
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      Text(
                        '\$${_totalAmount.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold, 
                          fontSize: 24,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
                
                const SizedBox(height: 48),
                
                // Book Button
                CustomButton(
                  text: AppStrings.confirmBooking,
                  onPressed: (_checkInDate != null && _checkOutDate != null && (!hasChecked || isAvailable)) 
                      ? () => _onBookPressed(context) 
                      : null,
                  isLoading: isLoading,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDateSelector({
    required String title,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.divider),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 8),
            Text(
              date != null ? _dateFormat.format(date) : AppStrings.selectDate,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: date != null ? AppColors.textPrimary : AppColors.textHint,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
