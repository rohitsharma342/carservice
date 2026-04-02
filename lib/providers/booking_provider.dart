import 'package:flutter/material.dart';
import '../models/booking_model.dart';
import '../models/service_model.dart';
import '../data/static_data.dart';

class BookingProvider extends ChangeNotifier {
  List<BookingModel> _bookings = [];
  bool _isLoading = false;
  String? _error;

  List<BookingModel> get bookings => _bookings;
  List<BookingModel> get upcomingBookings => _bookings
      .where((b) => b.date.isAfter(DateTime.now()) && b.status != BookingStatus.cancelled)
      .toList();
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<String> get timeSlots => StaticData.timeSlots;
  List<String> get paymentMethods => StaticData.paymentMethods;

  Future<void> loadBookings() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    _bookings = StaticData.getSampleBookings();

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> createBooking({
    required ServiceModel service,
    required DateTime date,
    required String time,
    required String location,
    required String paymentMethod,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1));

      if (location.isEmpty) {
        _error = 'Please enter a location';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final newBooking = BookingModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        service: service,
        date: date,
        time: time,
        location: location,
        paymentMethod: paymentMethod,
        status: BookingStatus.confirmed,
        createdAt: DateTime.now(),
      );

      _bookings.insert(0, newBooking);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Booking failed. Please try again.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> cancelBooking(String bookingId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final index = _bookings.indexWhere((b) => b.id == bookingId);
      if (index != -1) {
        _bookings[index] = _bookings[index].copyWith(status: BookingStatus.cancelled);
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to cancel booking';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> rescheduleBooking(String bookingId, DateTime newDate, String newTime) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final index = _bookings.indexWhere((b) => b.id == bookingId);
      if (index != -1) {
        _bookings[index] = _bookings[index].copyWith(
          date: newDate,
          time: newTime,
        );
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to reschedule booking';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}