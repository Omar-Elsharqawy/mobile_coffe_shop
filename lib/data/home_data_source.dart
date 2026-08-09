import 'package:flutter/cupertino.dart';
import 'package:mobile_coffee_shop/models/category_model.dart';
import 'package:mobile_coffee_shop/models/proudcts_model.dart';

class HomeDataSource {
  List<CategoryModel> get categories => [
    CategoryModel(id: 0, name: 'All coffee'),
    CategoryModel(id: 1, name: 'Machiato'),
    CategoryModel(id: 2, name: 'Latte'),
    CategoryModel(id: 3, name: 'V60'),
    CategoryModel(id: 4, name: 'Americano'),
  ];
  List<ProudctsModel> get proudcts => [
    ProudctsModel(
      id: 1,
      name: 'Caffe Mocha',
      type: 'Deep Foam',
      image:"assets/coffee1.jpeg",
      description:'A cappuccino is an approximately 150 ml (5 oz) beverage,with milk 25 ml .',
      price: 4.53,
      rate: 4.5,
    ),
    ProudctsModel(
      id: 2,
      name: 'flat white',
      type: 'Deep Foam',
      image:"assets/coffee2.jpeg",
      description:'A cappuccino is an approximately 150 ml (5 oz) beverage,with milk 25 ml .',
      price: 4.53,
      rate: 4.5,
    ),
    ProudctsModel(
      id: 3,
      name: 'Caffe Mocha',
      type: 'Deep Foam',
      image:"assets/coffee3.jpeg",
      description:'A cappuccino is an approximately 150 ml (5 oz) beverage,with milk 25 ml .',
      price: 4.53,
      rate: 4.5,
    ),
    ProudctsModel(
      id: 4,
      name: 'Caffe Mocha',
      type: 'Deep Foam',
      image:"assets/coffee4.jpeg",
      description:'A cappuccino is an approximately 150 ml (5 oz) beverage,with milk 25 ml .',
      price: 4.53,
      rate: 4.5,
    ),
    ProudctsModel(
      id: 5,
      name: 'Caffe Mocha',
      type: 'Deep Foam',
      image:"assets/coffee5.jpeg",
      description:'A cappuccino is an approximately 150 ml (5 oz) beverage,with milk 25 ml .',
      price: 4.53,
      rate: 4.5,
    ),
    ProudctsModel(
      id: 6,
      name: 'Caffe Mocha',
      type: 'Deep Foam',
      image:"assets/coffee6.jpeg",
      description:'A cappuccino is an approximately 150 ml (5 oz) beverage,with milk 25 ml .',
      price: 4.53,
      rate: 4.5,
    ),
    ProudctsModel(
      id: 7,
      name: 'Caffe Mocha',
      type: 'Deep Foam',
      image:"assets/coffee7.jpeg",
      description:'A cappuccino is an approximately 150 ml (5 oz) beverage,with milk 25 ml .',
      price: 4.53,
      rate: 4.5,
    ),
    ProudctsModel(
      id: 8,
      name: 'Caffe Mocha',
      type: 'Deep Foam',
      image:"assets/coffee8.jpeg",
      description:'A cappuccino is an approximately 150 ml (5 oz) beverage,with milk 25 ml .',
      price: 4.53,
      rate: 4.5,
    ),
  ];
}
