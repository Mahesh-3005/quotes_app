import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quotes/models/quote.dart';
import 'package:quotes/services/api_services.dart';

class QuoteController extends GetxController {
  var quotes = <Quote>[].obs;
  var favorites = <Quote>[].obs;
  var currentQuote = Rx<Quote?>(null);
  var isLoading = false.obs;

  @override
  void onInit() async {
    await loadQuotes();
    super.onInit();
  }

  Future<void> loadQuotes() async {
    try {
      isLoading.value = true;
      quotes.value = await ApiService.fetchQuotes();
      getRandomQuote();
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to load quotes",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.black87,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void getRandomQuote() {
    if (quotes.isEmpty) return;

    final random = Random();
    currentQuote.value = quotes[random.nextInt(quotes.length)];
  }

  void addToFavorites() {
    if (!favorites.contains(currentQuote.value)) {
      favorites.add(currentQuote.value!);
    } else {
      Get.snackbar(
        "Info",
        "Already added",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.black87,
        colorText: Colors.white,
      );
    }
  }

  void removeFromFavorites(Quote quote) {
    favorites.remove(quote);
  }
}
