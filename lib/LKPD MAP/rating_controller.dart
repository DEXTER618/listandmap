import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RatingController extends GetxController {
  final userRatings = <String, int>{
    'Andi': 4,
    'Budi': 5,
    'Citra': 3,
  }.obs;

  final usernameController = TextEditingController();
  final rating = 3.obs;

  void updateRating(String username, int ratingVal) {
    userRatings[username] = ratingVal;
  }
}
