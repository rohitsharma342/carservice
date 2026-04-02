import 'service_model.dart';

enum BookingStatus { pending, confirmed, inProgress, completed, cancelled }

class BookingModel {
  final String id;
  final ServiceModel service;
  final DateTime date;
  final String time;
  final String location;
  final String paymentMethod;
  final BookingStatus status;
  final DateTime createdAt;

  BookingModel({
    required this.id,
    required this.service,
    required this.date,
    required this.time,
    required this.location,
    required this.paymentMethod,
    required this.status,
    required this.createdAt,
  });

  BookingModel copyWith({
    String? id,
    ServiceModel? service,
    DateTime? date,
    String? time,
    String? location,
    String? paymentMethod,
    BookingStatus? status,
    DateTime? createdAt,
  }) {
    return BookingModel(
      id: id ?? this.id,
      service: service ?? this.service,
      date: date ?? this.date,
      time: time ?? this.time,
      location: location ?? this.location,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  String get statusText {
    switch (status) {
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.confirmed:
        return 'Confirmed';
      case BookingStatus.inProgress:
        return 'In Progress';
      case BookingStatus.completed:
        return 'Completed';
      case BookingStatus.cancelled:
        return 'Cancelled';
    }
  }
}