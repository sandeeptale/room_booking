import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:room_book/core/constants/app_colors.dart';
import 'package:room_book/core/constants/app_strings.dart';
import 'package:room_book/data/models/booking_model.dart';
import 'package:room_book/widgets/custom_button.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final BookingModel booking;

  const BookingConfirmationScreen({Key? key, required this.booking}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final DateFormat formatter = DateFormat('MMM dd, yyyy');

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            
            // Success Icon
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white24,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_outline,
                size: 80,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            
            // Success Text
            const Text(
              AppStrings.bookingConfirmed,
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            
            // Receipt Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Booking Details',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  _buildDetailRow('Room', booking.room.title),
                  const SizedBox(height: 16),
                  
                  _buildDetailRow('Check-in', formatter.format(booking.checkInDate)),
                  const SizedBox(height: 16),
                  
                  _buildDetailRow('Check-out', formatter.format(booking.checkOutDate)),
                  const SizedBox(height: 16),
                  
                  _buildDetailRow('Total Amount', '\$${booking.totalAmount.toStringAsFixed(2)}', isTotal: true),
                ],
              ),
            ),
            
            const Spacer(),
            
            // Bottom Buttons
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: CustomButton(
                text: AppStrings.backToHome,
                color: Colors.white,
                textColor: AppColors.primary,
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: isTotal ? 16 : 14,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: isTotal ? 18 : 14,
          ),
        ),
      ],
    );
  }
}
