import 'dart:convert';
import 'package:flutter/material.dart';
import '../utils/price_calculator.dart';

class ItemDetailScreen extends StatelessWidget {
  final Map item;

  const ItemDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final image = item['image'];

    final result = calculateOrder(
      pricePerDay: item['price'],
      startDate: DateTime.now(),
      endDate: DateTime.now().add(const Duration(days: 2)),
    );

    return Scaffold(
      appBar: AppBar(title: Text(item['title'] ?? "")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // IMAGE FIX
            Container(
              height: 250,
              width: double.infinity,
              color: Colors.grey[300],
              child: image != null && image != ""
                  ? (image.toString().startsWith('http')
                      ? Image.network(
                          image,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        )
                      : Image.memory(
                          base64Decode(image),
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ))
                  : const Icon(Icons.image, size: 80),
            ),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['title'] ?? "",
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Rs ${item['price']}",
                    style: const TextStyle(fontSize: 18, color: Colors.green),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Earnings Breakdown",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text("Days: ${result['days']}"),
                  Text("Total: Rs ${result['totalPrice']}"),
                  Text("Commission: Rs ${result['commission']}"),
                  Text("Seller Gets: Rs ${result['sellerAmount']}"),
                  const SizedBox(height: 20),
                  const Text(
                    "Description",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(item['description'] ?? ""),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class ItemDetailScreen extends StatelessWidget {
//   final Map item;

//   const ItemDetailScreen({super.key, required this.item});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF2F4F5),

//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         foregroundColor: Colors.amber,
//         title: const Text("Item Details"),
//         actions: const [
//           Icon(Icons.favorite_border),
//           SizedBox(width: 10),
//         ],
//       ),

//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 🖼 IMAGE SECTION
//             Container(
//               height: 250,
//               width: double.infinity,
//               color: Colors.grey.shade300,
//               child: const Icon(Icons.image, size: 80),
//             ),

//             const SizedBox(height: 10),

//             // 📌 TITLE + PRICE
//             Container(
//               padding: const EdgeInsets.all(15),
//               color: Colors.white,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     item['title'] ?? '',
//                     style: const TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),

//                   const SizedBox(height: 10),

//                   Text(
//                     "Rs ${item['price']}",
//                     style: const TextStyle(
//                       fontSize: 18,
//                       color: Colors.green,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),

//                   const SizedBox(height: 10),

//                   // 🔥 RENT / SALE TAG
//                   Row(
//                     children: [
//                       if (item['isForRent'] == true)
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 5),
//                           margin: const EdgeInsets.only(right: 8),
//                           decoration: BoxDecoration(
//                             color: Colors.amber,
//                             borderRadius: BorderRadius.circular(5),
//                           ),
//                           child: const Text("For Rent"),
//                         ),
//                       if (item['isForSale'] == true)
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 5),
//                           decoration: BoxDecoration(
//                             color: Colors.black,
//                             borderRadius: BorderRadius.circular(5),
//                           ),
//                           child: const Text(
//                             "For Sale",
//                             style: TextStyle(color: Colors.white),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 10),

//             // 📄 DETAILS SECTION
//             Container(
//               padding: const EdgeInsets.all(15),
//               color: Colors.white,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Details",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       _detailItem("Category", item['category']),
//                       _detailItem("Rent Type", item['rentType']),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 10),

//             // 📝 DESCRIPTION
//             Container(
//               padding: const EdgeInsets.all(15),
//               color: Colors.white,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Description",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(item['description'] ?? ''),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 10),

//             // 📍 LOCATION
//             Container(
//               padding: const EdgeInsets.all(15),
//               color: Colors.white,
//               child: Row(
//                 children: [
//                   const Icon(Icons.location_on, color: Colors.grey),
//                   const SizedBox(width: 10),
//                   Text(item['location'] ?? "Unknown location"),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 80),
//           ],
//         ),
//       ),

//       // 🔥 BOTTOM ACTION BAR
//       bottomNavigationBar: Container(
//         padding: const EdgeInsets.all(10),
//         color: Colors.white,
//         child: Row(
//           children: [
//             // 💬 CHAT BUTTON
//             Expanded(
//               child: OutlinedButton(
//                 style: OutlinedButton.styleFrom(
//                   side: const BorderSide(color: Colors.black),
//                 ),
//                 onPressed: () {
//                   // TODO: Navigate to Chat Screen
//                 },
//                 child: const Text(
//                   "Chat",
//                   style: TextStyle(color: Colors.black),
//                 ),
//               ),
//             ),

//             const SizedBox(width: 10),

//             // 🛒 BOOK BUTTON
//             Expanded(
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.amber,
//                 ),
//                 onPressed: () {
//                   // TODO: Navigate to Booking Screen
//                 },
//                 child: const Text(
//                   "Book Now",
//                   style: TextStyle(color: Colors.black),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // 🔹 REUSABLE DETAIL WIDGET
//   Widget _detailItem(String title, dynamic value) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(color: Colors.grey),
//         ),
//         const SizedBox(height: 5),
//         Text(
//           value?.toString() ?? '',
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//       ],
//     );
//   }
// }
