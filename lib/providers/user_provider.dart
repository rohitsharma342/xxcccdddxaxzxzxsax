import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/order_model.dart';
import '../data/static_data.dart';

class UserProvider with ChangeNotifier {
  UserModel? _user;
  List<OrderModel> _orders = [];
  List<String> _notifications = [];

  UserModel? get user => _user;
  List<OrderModel> get orders => _orders;
  List<String> get notifications => _notifications;
  bool get isLoggedIn => _user?.isLoggedIn ?? false;

  UserProvider() {
    _loadUserData();
  }

  void _loadUserData() {
    _user = StaticData.defaultUser;
    _orders = StaticData.sampleOrders;
    _notifications = [
      'Your order ORD-003 has been confirmed!',
      'Flash sale starts tomorrow - Up to 50% off!',
      'Your order ORD-002 is on its way!',
    ];
    notifyListeners();
  }

  void updateProfile({
    String? name,
    String? email,
    String? phone,
    String? address,
  }) {
    if (_user != null) {
      if (name != null) _user!.name = name;
      if (email != null) _user!.email = email;
      if (phone != null) _user!.phone = phone;
      if (address != null) _user!.address = address;
      notifyListeners();
    }
  }

  void logout() {
    if (_user != null) {
      _user!.isLoggedIn = false;
    }
    notifyListeners();
  }

  void login() {
    _user = StaticData.defaultUser;
    _user!.isLoggedIn = true;
    notifyListeners();
  }

  OrderModel? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((o) => o.id == orderId);
    } catch (e) {
      return null;
    }
  }

  void addOrder(OrderModel order) {
    _orders.insert(0, order);
    _notifications.insert(0, 'Order ${order.id} placed successfully!');
    notifyListeners();
  }

  void clearNotification(int index) {
    if (index >= 0 && index < _notifications.length) {
      _notifications.removeAt(index);
      notifyListeners();
    }
  }
}