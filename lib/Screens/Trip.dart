// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:temple/TabBar.dart';

// class Trip extends StatelessWidget {
//   const Trip({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         title: Text(
//           "Kashi & Ayodhya Yatra",
//           style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
//         ),
//         actions: [
//           Container(
//             width: 80,
//             height: 30,
//             margin: const EdgeInsets.only(right: 15),
//             padding: const EdgeInsets.all(5),
//             decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade300),
//                 borderRadius: BorderRadius.circular(8)),
//             child: Row(
//               children: [
//                 Image.asset(
//                   'assets/arrow.png',
//                   height: 20,
//                   width: 20,
//                 ),
//                 const SizedBox(
//                   width: 8,
//                 ),
//                 const Text(
//                   "Share",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//       body: Column(
//           children: [
//             Container(
//               margin: const EdgeInsets.only(left: 20),
//               child: Stack(
//                 children: [
//                   Container(
//                     width: 622,
//                     height: 230,
//                     decoration: const BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(10)),
//                       image: DecorationImage(
//                         fit: BoxFit.cover,
//                         image: AssetImage('assets/image.png'),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     left: 0,
//                     child: Container(
//                       padding:
//                           const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         border: Border.all(color: const Color(0xFFFF6F27)),
//                         borderRadius: const BorderRadius.only(
//                           topLeft: Radius.circular(5),
//                           bottomRight: Radius.circular(5),
//                         ),
//                       ),
//                       child: const Row(
//                         children: [
//                           Text(
//                             "5 days Yatra",
//                             style: TextStyle(
//                                 color: Color(0xFFFF6F27),
//                                 fontFamily: 'Inter',
//                                 fontWeight: FontWeight.bold),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(
//               height: 15,
//             ),
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   margin: const EdgeInsets.only(left: 12),
//                   width: 270,
//                   //color: Colors.brown,
//                   child: Column(
//                     children: [
//                       IconText('assets/star.png', "4.8 | 12K Reviews"),
//                       IconText('assets/speaker.png',
//                           "Transport, Stay, VIP Darshan, Guide"),
//                       IconText('assets/calendar.png', "March 25, 2025"),
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             width: 29,
//                             height: 30,
//                             child: Image.asset('assets/sphere.png'),
//                           ),
//                           Row(
//                             children: [
//                               Places("Kashi"),
//                               const SizedBox(
//                                 width: 5,
//                               ),
//                               Places("Ayodhya"),
//                               const SizedBox(
//                                 width: 5,
//                               ),
//                               Places("Sarnath")
//                             ],
//                           )
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Price: ",
//                       style: GoogleFonts.inter(fontSize: 11,
//                         color: const Color(0xFFFF6F27),
//                       ),
//                     ),
//                     Text(
//                       "₹15,000",
//                       style: GoogleFonts.inter(
//                           fontSize: 13,
//                           color: const Color(0xFFFF6F27),
//                           fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//             const SizedBox(
//               height: 15,
//             ),
//             const TripTabBar(),

//           ],
//         ),
      
//     );
//   }
// }

// Widget IconText(String image, String title) {
//   return Row(
//     children: [
//       Container(
//         width: 30,
//         height: 30,
//         child: Image.asset(image),
//       ),
//       Text(
//         title,
//         style: GoogleFonts.inter(color: Color(0xFF23334A),fontSize: 13, fontWeight: FontWeight.w500),
//       ),
//     ],
//   );
// }

// Widget Places(String title) {
//   return Container(
//     width: 65,
//     height: 25,
//     decoration: BoxDecoration(
//         color: const Color(0xFFF0E18), borderRadius: BorderRadius.circular(15)),
//     child: Center(
//       child: Text(title, style: GoogleFonts.inter(color: Color(0xFFFF6F27))),
//     ),
//   );
// }
