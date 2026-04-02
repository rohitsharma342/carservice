import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/car_model.dart';
import '../data/static_data.dart';

class ProfileProvider extends ChangeNotifier {
  UserModel? _user;
  List<CarModel> _cars = [];
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  List<CarModel> get cars => _cars;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadProfile() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    _user = StaticData.defaultUser;
    _cars = List.from(StaticData.defaultCars);

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> updateProfile(String name, String email, String? phone) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      if (name.isEmpty || email.isEmpty) {
        _error = 'Name and email are required';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      if (!_isValidEmail(email)) {
        _error = 'Please enter a valid email';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _user = _user?.copyWith(
        name: name,
        email: email,
        phone: phone,
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to update profile';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> addCar(CarModel car) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 300));

      _cars.add(car);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to add car';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateCar(CarModel car) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 300));

      final index = _cars.indexWhere((c) => c.id == car.id);
      if (index != -1) {
        _cars[index] = car;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to update car';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteCar(String carId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 300));

      _cars.removeWhere((c) => c.id == carId);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to delete car';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}