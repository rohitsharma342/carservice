import '../models/service_model.dart';
import '../models/booking_model.dart';
import '../models/car_model.dart';
import '../models/user_model.dart';

class StaticData {
  static final List<ServiceModel> services = [
    ServiceModel(
      id: '1',
      name: 'Basic Wash',
      description: 'A quick exterior wash to remove dirt and grime. Perfect for regular maintenance and keeping your car looking fresh.',
      price: 15.99,
      duration: 30,
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
      rating: 4.5,
      reviewCount: 234,
      category: 'Exterior',
      features: ['Exterior Wash', 'Tire Cleaning', 'Window Cleaning'],
      isTrending: true,
    ),
    ServiceModel(
      id: '2',
      name: 'Premium Wash',
      description: 'Complete interior and exterior cleaning with premium products. Includes vacuuming, dashboard cleaning, and air freshener.',
      price: 34.99,
      duration: 60,
      imageUrl: 'https://images.unsplash.com/photo-1520340356584-f9917d1eea6f?w=800',
      rating: 4.8,
      reviewCount: 456,
      category: 'Full Service',
      features: ['Exterior Wash', 'Interior Vacuum', 'Dashboard Polish', 'Air Freshener', 'Tire Shine'],
      isTrending: true,
    ),
    ServiceModel(
      id: '3',
      name: 'Deluxe Detail',
      description: 'Our most comprehensive service including hand wax, leather conditioning, and engine bay cleaning.',
      price: 79.99,
      duration: 120,
      imageUrl: 'https://images.unsplash.com/photo-1507136566006-cfc505b114fc?w=800',
      rating: 4.9,
      reviewCount: 189,
      category: 'Detailing',
      features: ['Full Exterior Detail', 'Interior Deep Clean', 'Hand Wax', 'Leather Conditioning', 'Engine Bay Clean'],
      isTrending: false,
    ),
    ServiceModel(
      id: '4',
      name: 'Express Wash',
      description: 'Quick 15-minute wash for busy professionals. Get in and out fast with a sparkling clean car.',
      price: 9.99,
      duration: 15,
      imageUrl: 'https://images.unsplash.com/photo-1449965408869-eaa3f722e40d?w=800',
      rating: 4.2,
      reviewCount: 567,
      category: 'Exterior',
      features: ['Quick Exterior Rinse', 'Soap Wash', 'Dry'],
      isTrending: true,
    ),
    ServiceModel(
      id: '5',
      name: 'Interior Only',
      description: 'Deep interior cleaning service. Perfect for those who need a thorough inside clean.',
      price: 29.99,
      duration: 45,
      imageUrl: 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=800',
      rating: 4.6,
      reviewCount: 312,
      category: 'Interior',
      features: ['Full Vacuum', 'Seat Cleaning', 'Dashboard Polish', 'Window Clean Inside'],
      isTrending: false,
    ),
    ServiceModel(
      id: '6',
      name: 'Ceramic Coating',
      description: 'Professional ceramic coating application for long-lasting protection and shine.',
      price: 199.99,
      duration: 180,
      imageUrl: 'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?w=800',
      rating: 5.0,
      reviewCount: 89,
      category: 'Protection',
      features: ['Paint Correction', 'Ceramic Application', '2 Year Protection', 'Hydrophobic Finish'],
      isTrending: false,
    ),
  ];

  static final List<String> serviceCategories = [
    'All',
    'Exterior',
    'Interior',
    'Full Service',
    'Detailing',
    'Protection',
  ];

  static final List<String> priceRanges = [
    'All Prices',
    'Under \$20',
    '\$20 - \$50',
    '\$50 - \$100',
    'Over \$100',
  ];

  static final List<String> timeSlots = [
    '08:00 AM',
    '09:00 AM',
    '10:00 AM',
    '11:00 AM',
    '12:00 PM',
    '01:00 PM',
    '02:00 PM',
    '03:00 PM',
    '04:00 PM',
    '05:00 PM',
  ];

  static final List<String> paymentMethods = [
    'Credit Card',
    'Debit Card',
    'PayPal',
    'Apple Pay',
    'Google Pay',
    'Cash',
  ];

  static UserModel defaultUser = UserModel(
    id: '1',
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '+1 234 567 8900',
    profileImage: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400',
  );

  static List<CarModel> defaultCars = [
    CarModel(
      id: '1',
      make: 'Toyota',
      model: 'Camry',
      year: '2022',
      color: 'Silver',
      licensePlate: 'ABC 1234',
    ),
    CarModel(
      id: '2',
      make: 'Honda',
      model: 'Civic',
      year: '2021',
      color: 'Black',
      licensePlate: 'XYZ 5678',
    ),
  ];

  static List<BookingModel> getSampleBookings() {
    return [
      BookingModel(
        id: '1',
        service: services[1],
        date: DateTime.now().add(const Duration(days: 2)),
        time: '10:00 AM',
        location: '123 Main Street, City',
        paymentMethod: 'Credit Card',
        status: BookingStatus.confirmed,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      BookingModel(
        id: '2',
        service: services[0],
        date: DateTime.now().add(const Duration(days: 5)),
        time: '02:00 PM',
        location: '456 Oak Avenue, Town',
        paymentMethod: 'PayPal',
        status: BookingStatus.pending,
        createdAt: DateTime.now(),
      ),
    ];
  }
}