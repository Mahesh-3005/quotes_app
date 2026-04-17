import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/quote_controller.dart';

// class FavoritesScreen extends StatelessWidget {
//   final controller = Get.find<QuoteController>();

//   FavoritesScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Favorites")),
//       body: Obx(() {
//         if (controller.favorites.isEmpty) {
//           return const Center(child: Text("No favorites yet"));
//         }

//         return ListView.builder(
//           itemCount: controller.favorites.length,
//           itemBuilder: (context, index) {
//             final quote = controller.favorites[index];

//             return ListTile(
//               title: Text(quote.text),
//               subtitle: Text(quote.author),
//               trailing: IconButton(
//                 icon: const Icon(Icons.delete),
//                 onPressed: () {
//                   controller.removeFromFavorites(quote);
//                 },
//               ),
//             );
//           },
//         );
//       }),
//     );
//   }
// }

// class FavoritesScreen extends StatelessWidget {
//   final controller = Get.find<QuoteController>();

//   FavoritesScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // 🌙 Background (same as home)
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Color(0xFF1E1E2C),
//                   Color(0xFF3A3A5A),
//                 ],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//           ),

//           // 📱 Content
//           SafeArea(
            
//             child: Obx(() {
//               if (controller.favorites.isEmpty) {
//                 return const Center(
//                   child: Text(
//                     "No favorites yet 💔",
//                     style: TextStyle(color: Colors.white70, fontSize: 16),
//                   ),
//                 );
//               }

//               return Padding(
//                 padding: const EdgeInsets.only(top: 40), // Leave space for the title
//                 child: ListView.builder(
//                   padding: const EdgeInsets.all(16),
//                   itemCount: controller.favorites.length,
//                   itemBuilder: (context, index) {
//                     final quote = controller.favorites[index];
                
//                     return Container(
//                       margin: const EdgeInsets.only(bottom: 16),
//                       padding: const EdgeInsets.all(18),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                           color: Colors.white.withOpacity(0.2),
//                         ),
//                       ),
//                       child: Stack(
//                         children: [
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "“${quote.text}”",
//                                 style: const TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 18,
//                                   height: 1.4,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               const SizedBox(height: 10),
//                               Text(
//                                 "- ${quote.author}",
//                                 style: const TextStyle(
//                                   color: Colors.white70,
//                                   fontStyle: FontStyle.italic,
//                                 ),
//                               ),
//                             ],
//                           ),
                
//                           // ❌ Delete Button
//                           Positioned(
//                             top: 0,
//                             right: 0,
//                             child: GestureDetector(
//                               onTap: () {
//                                 controller.removeFromFavorites(quote);
                
//                                 Get.snackbar(
//                                   "Removed",
//                                   "Quote removed from favorites",
//                                   snackPosition: SnackPosition.BOTTOM,
//                                   backgroundColor: Colors.black87,
//                                   colorText: Colors.white,
//                                 );
//                               },
//                               child: Container(
//                                 padding: const EdgeInsets.all(8),
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   color: Colors.black.withOpacity(0.4),
//                                 ),
//                                 child: const Icon(
//                                   Icons.delete,
//                                   color: Colors.red,
//                                   size: 20,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               );
//             }),
//           ),

//           // 🔝 Top Title (same style as home)
//           Positioned(
//             top: 50,
//             left: 20,
//             right: 20,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   children: const [
//                     Icon(Icons.favorite, color: Colors.white, size: 20),
//                     SizedBox(width: 8),
//                     Text(
//                       "Favorites",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         letterSpacing: 1,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/quote_controller.dart';

class FavoritesScreen extends StatelessWidget {
  final controller = Get.find<QuoteController>();

  FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌙 Background Gradient (same as home)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF1E1E2C),
                  Color(0xFF3A3A5A),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 📱 Main Content
          SafeArea(
            child: Obx(() {
              if (controller.favorites.isEmpty) {
                return const Center(
                  child: Text(
                    "No favorites yet 💔",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                );
              }

              return Padding(
                padding: const EdgeInsets.only(top: 40),
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.favorites.length,
                  itemBuilder: (context, index) {
                    final quote = controller.favorites[index];

                    return Dismissible(
                      key: Key(quote.id.toString()),
                      direction: DismissDirection.endToStart,

                      // 🔴 Background while swiping
                      background: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        alignment: Alignment.centerRight,
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.85),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.delete,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),

                      onDismissed: (direction) {
                        controller.removeFromFavorites(quote);

                        Get.snackbar(
                          "Removed",
                          "Quote removed from favorites",
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.black87,
                          colorText: Colors.white,
                          margin: const EdgeInsets.all(10),
                          borderRadius: 10,
                        );
                      },

                      // 💎 Quote Card
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.2),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "“${quote.text}”",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "- ${quote.author}",
                              style: const TextStyle(
                                color: Colors.white70,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
          ),

          // 🔝 Top Header (same style as home)
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Row(
              children: const [
                Icon(Icons.favorite, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text(
                  "Favorites",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}