import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/quote_controller.dart';

// class HomeScreen extends StatelessWidget {
//   final controller = Get.put(QuoteController());

//   HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Daily Quote Explorer")),
//       body: Center(
//         child: Obx(() {
//           final quote = controller.currentQuote.value;

//           if (quote == null) return const CircularProgressIndicator();

//           return Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 '"${quote.text}"',
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontSize: 20),
//               ),
//               const SizedBox(height: 10),
//               Text("- ${quote.author}"),

//               const SizedBox(height: 20),

//               ElevatedButton(
//                 onPressed: controller.getRandomQuote,
//                 child: const Text("Get New Quote"),
//               ),

//               ElevatedButton(
//                 onPressed: controller.addToFavorites,
//                 child: const Text("Save to Favorites"),
//               ),
//             ],
//           );
//         }),
//       ),
//     );
//   }
// }


class HomeScreen extends StatelessWidget {
  final controller = Get.put(QuoteController());

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final quote = controller.currentQuote.value;

        if (quote == null) {
          return const Center(child: Text("No Quote"));
        }

        return GestureDetector(
          onTap: controller.getRandomQuote, 
          child: Stack(
            children: [
              // Background Gradient
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1E1E2C), Color(0xFF3A3A5A)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              // Quote Content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "“${quote.text}”",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 26,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "- ${quote.author}",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: 50,
                left: 20,
                right: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                        SizedBox(width: 8),
                        Text(
                          "Daily Quote Explorer",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Positioned(
                right: 20,
                bottom: 120,
                child: Column(
                  children: [
                    // Favorite Button
                    GestureDetector(
                      onTap: () {
                        controller.addToFavorites();

                        Get.snackbar(
                          "Saved",
                          "Added to favorites",
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.black87,
                          colorText: Colors.white,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.15),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                          ),
                        ),
                        child: const Icon(
                          Icons.favorite,
                          color: Colors.red,
                          size: 28,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Next Button
                    GestureDetector(
                      onTap: controller.getRandomQuote,
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.15),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                          ),
                        ),
                        child: const Icon(
                          Icons.refresh,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Hint Text
              Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    "Tap anywhere for next quote",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
