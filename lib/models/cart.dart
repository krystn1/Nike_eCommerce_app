import 'package:e_commerce_app/models/shoe.dart';
import 'package:flutter/material.dart';

class Cart extends ChangeNotifier{

  // List of shoes for sale
  List<Shoe> shoeShop = [
    Shoe(
      name: "Air Jordans 1", 
      price: "236", 
      imagePath: "lib/images/jordans_four_background_removed.png", 
      description: "Cool for basketball!"
      ),

      Shoe(
      name: "Zoom Freak", 
      price: "250", 
      imagePath: "lib/images/jordans_two.png", 
      description: "The foward thinking design of his latest signature shoe"
      ),

      Shoe(
      name: "Candy Kicks", 
      price: "200", 
      imagePath: "lib/images/jordans_three.png", 
      description: "Sweet!"
      ),

      Shoe(
      name: "Air Force 2", 
      price: "187", 
      imagePath: "lib/images/jordans_one.png", 
      description: "Aye! Aye! Captain"
      ),
  ];

  // List of items in user cart
  List<Shoe> usercart = [];

  // Get list of shoes for sale
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  // Get cart
  List<Shoe> getUsercart() {
    return usercart;
  }

  // Add items to cart
  void addItemToCart(Shoe shoe) {
    usercart.add(shoe);
    notifyListeners();
  }

  // Remove items from cart
  void removeItemFromCart(Shoe shoe) {
    usercart.remove(shoe);
    notifyListeners();
  }
}