// import 'package:flutter/material.dart';
// import 'package:temple_app/Components/DummyData.dart';
// import 'package:temple_app/FeaturedPackages.dart';
// import 'package:temple_app/Components/DummyData.dart';

// class ViewScreen extends StatelessWidget {
//   const ViewScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         child: Container(
//           margin: const EdgeInsets.all(18),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(
//                 height: 20,
//               ),
//               const Text(
//                 "Pilgrimage Travel Assistance",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 10),
//               Row(
//                 //mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   Container(
//                     width: 295,
//                     child: TextFormField(
//                       decoration: InputDecoration(
//                         contentPadding:
//                             const EdgeInsets.symmetric(vertical: 10),
//                         prefixIcon: const Icon(
//                           Icons.search,
//                           size: 30,
//                           color: Colors.grey,
//                         ),
//                         hintText: 'Search for travel packages or agents',
//                         labelStyle: const TextStyle(color: Colors.grey),
//                         border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(40),
//                             borderSide: const BorderSide(color: Colors.grey)),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 10,),
//                   Container(
//                     width: 50,
//                     height: 50,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(color: const Color(0xFFFF6F27), width: 2),
//                         ),
//                     child: Image.asset('assets/equalizer.png',color: const Color(0xFFFF6F27),),
//                     ),
//                 ],
//               ),
//               const SizedBox(
//                 height: 15,
//               ),
//               SizedBox(
//                 height: 100,
//                 child: ListView.separated(
//                   separatorBuilder: (context, index) {
//                     return const SizedBox(
//                       width: 18,
//                     );
//                   },
//                   itemCount: DummyDataList.explore.length,
//                   scrollDirection: Axis.horizontal,
//                   itemBuilder: (context, index) {
//                     var product = DummyDataList.explore[index];
//                     return Column(
//                       children: [
//                         CircleAvatar(
//                           radius: 35,
//                           backgroundImage: NetworkImage(product.image),
//                         ),
//                         Text(product.title),
//                       ],
//                     );
//                   },
//                 ),
//               ),
//               const Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     "Featured Packages",
//                     style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
//                   ),
//                   Text(
//                     "View more",
//                     style: TextStyle(fontSize: 18, color: Colors.deepOrange),
//                   )
//                 ],
//               ),
//               SizedBox(
//                 height: 800,
//                 child: ListView.separated(
//                   physics: const NeverScrollableScrollPhysics(),
//                   separatorBuilder: (context, index) {
//                     return const SizedBox(
//                       height: 20,
//                     );
//                   },
//                   scrollDirection: Axis.vertical,
//                   itemCount: 4,
//                   itemBuilder: (context, index) {
//                     return const Featuredpackages();
//                   },
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
