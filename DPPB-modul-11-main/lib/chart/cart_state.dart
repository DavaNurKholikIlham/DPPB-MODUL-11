import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String name;
  final int price;

  const Product({required this.name, required this.price});

  @override
  List<Object> get props => [name, price];
}

class CartState extends Equatable {
  final List<Product> items;

  const CartState({this.items = const []});

  int get totalItems => items.length;
  
  int get totalPrice => 
      items.fold(0, (total, product) => total + product.price);

  CartState copyWith({List<Product>? items}) {
    return CartState(items: items ?? this.items);
  }

  @override
  List<Object> get props => [items];
}