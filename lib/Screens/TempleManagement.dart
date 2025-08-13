// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';


// class Templemanagement extends StatelessWidget {
//   const Templemanagement({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             Container(margin:const EdgeInsets.only(left: 15,right: 15),
//               child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text("Temple Management",style: GoogleFonts.inter(fontWeight: FontWeight.w600,fontSize: 15),),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 5, vertical: 4),
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color(0xFFFF6F27),
//                       ),
//                       borderRadius: const BorderRadius.all(
//                         Radius.circular(5),
//                       ),
//                     ),
//                     child: const Row(
//                       children: [
//                         Icon(Icons.add,size: 12,color: Color(0xFFFF6F27),),
//                         const SizedBox(
//                           width: 5,
//                         ),
//                         Text(
//                           "Add Temple",
//                           style: TextStyle(
//                             color: Color(0xFFFF6F27),
//                             fontFamily: 'Inter',
//                             fontWeight: FontWeight.w500
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 10,),
//             SizedBox(
//               height: 800,
//               child: ListView.separated(
//                 //physics: const NeverScrollableScrollPhysics(),
//                 separatorBuilder: (context, index) {
//                   return const SizedBox(
//                     height: 1,
//                   );
//                 },
//                 scrollDirection: Axis.vertical,
//                 itemCount: 4,
//                 itemBuilder: (context, index) {
//                   return const Temples();
//                 },
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
