import 'car_model.dart';

class CartModel {
  final CarModel car;
  int quantity;

  CartModel({
    required this.car,
    this.quantity = 1,
  });

  int get totalPrice => car.price * quantity;
}